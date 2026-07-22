import 'dart:io';

import 'package:task_manager/exceptions/task_exceptions.dart';
import 'package:task_manager/models/priority.dart';
import 'package:task_manager/models/simple_task.dart';
import 'package:task_manager/models/urgent_task.dart';
import 'package:task_manager/repository/task_repository.dart';
import 'package:test/test.dart';

void main() {
  late String testFilePath;
  late TaskRepository repo;

  setUp(() {
    // Chaque test utilise son propre fichier temporaire pour ne pas
    // interférer avec les autres tests ni avec tasks.json.
    testFilePath =
        'test_tasks_${DateTime.now().microsecondsSinceEpoch}.json';
    repo = TaskRepository(testFilePath);
  });

  tearDown(() {
    final file = File(testFilePath);
    if (file.existsSync()) {
      file.deleteSync();
    }
  });

  test('add() ajoute une tâche récupérable via getAll()', () {
    final task = SimpleTask(id: '1', title: 'Apprendre Dart', priority: Priority.medium);
    repo.add(task);

    final tasks = repo.getAll();
    expect(tasks.length, 1);
    expect(tasks.first.title, 'Apprendre Dart');
  });

  test('add() avec un id déjà utilisé lève InvalidTaskException', () {
    repo.add(SimpleTask(id: '1', title: 'Tâche A', priority: Priority.low));

    expect(
      () => repo.add(SimpleTask(id: '1', title: 'Tâche B', priority: Priority.high)),
      throwsA(isA<InvalidTaskException>()),
    );
  });

  test('getById() lève TaskNotFoundException si l\'id est inconnu', () {
    expect(
      () => repo.getById('inexistant'),
      throwsA(isA<TaskNotFoundException>()),
    );
  });

  test('completeTask() marque une tâche comme terminée', () {
    repo.add(SimpleTask(id: '1', title: 'Faire les courses', priority: Priority.low));

    repo.completeTask('1');

    expect(repo.getById('1').isCompleted, isTrue);
  });

  test('delete() retire une tâche du dépôt', () {
    repo.add(SimpleTask(id: '1', title: 'À supprimer', priority: Priority.medium));

    repo.delete('1');

    expect(repo.getAll(), isEmpty);
    expect(() => repo.getById('1'), throwsA(isA<TaskNotFoundException>()));
  });

  test('UrgentTask a toujours la priorité high et une raison', () {
    final urgent = UrgentTask(id: '1', title: 'Corriger le bug prod', reason: 'client bloqué');
    repo.add(urgent);

    final saved = repo.getById('1') as UrgentTask;
    expect(saved.priority, Priority.high);
    expect(saved.reason, 'client bloqué');
    expect(saved.describe(), contains('URGENT'));
  });

  test('les tâches sont persistées et rechargées depuis le fichier JSON', () {
    repo.add(SimpleTask(id: '1', title: 'Persistée', priority: Priority.high));
    repo.add(UrgentTask(id: '2', title: 'Urgente', reason: 'deadline'));

    // On simule un redémarrage de l'application en recréant un
    // TaskRepository pointant vers le même fichier.
    final reloaded = TaskRepository(testFilePath);
    final tasks = reloaded.getAll();

    expect(tasks.length, 2);
    expect(tasks.whereType<UrgentTask>().length, 1);
  });

  test('getAll(sortBy: SortBy.priority) trie du plus urgent au moins urgent', () {
    repo.add(SimpleTask(id: '1', title: 'Basse', priority: Priority.low));
    repo.add(SimpleTask(id: '2', title: 'Haute', priority: Priority.high));
    repo.add(SimpleTask(id: '3', title: 'Moyenne', priority: Priority.medium));

    final sorted = repo.getAll(sortBy: SortBy.priority);

    expect(sorted.map((t) => t.priority).toList(),
        [Priority.high, Priority.medium, Priority.low]);
  });
}
