import 'dart:convert';
import 'dart:io';

import '../exceptions/task_exceptions.dart';
import '../models/task.dart';
import 'repository.dart';

/// Champ de tri disponible pour [TaskRepository.getAll].
enum SortBy { none, priority, dueDate }

/// Dépôt concret de tâches. Implémente `Repository<Task>` (générique)
/// et persiste les données dans un fichier JSON local.
class TaskRepository implements Repository<Task> {
  final String filePath;
  final List<Task> _tasks = [];

  TaskRepository(this.filePath) {
    _load();
  }

  @override
  void add(Task item) {
    if (_tasks.any((t) => t.id == item.id)) {
      throw InvalidTaskException(
          'Une tâche avec l\'id "${item.id}" existe déjà.');
    }
    _tasks.add(item);
    _save();
  }

  @override
  List<Task> getAll({SortBy sortBy = SortBy.none}) {
    final list = List<Task>.from(_tasks);
    switch (sortBy) {
      case SortBy.priority:
        // high > medium > low
        list.sort((a, b) => b.priority.index.compareTo(a.priority.index));
        break;
      case SortBy.dueDate:
        list.sort((a, b) {
          if (a.dueDate == null && b.dueDate == null) return 0;
          if (a.dueDate == null) return 1;
          if (b.dueDate == null) return -1;
          return a.dueDate!.compareTo(b.dueDate!);
        });
        break;
      case SortBy.none:
        break;
    }
    return list;
  }

  @override
  Task getById(String id) {
    return _tasks.firstWhere(
      (t) => t.id == id,
      orElse: () => throw TaskNotFoundException('Aucune tâche avec l\'id "$id".'),
    );
  }

  @override
  void update(Task item) {
    final index = _tasks.indexWhere((t) => t.id == item.id);
    if (index == -1) {
      throw TaskNotFoundException('Aucune tâche avec l\'id "${item.id}".');
    }
    _tasks[index] = item;
    _save();
  }

  @override
  void delete(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) {
      throw TaskNotFoundException('Aucune tâche avec l\'id "$id".');
    }
    _tasks.removeAt(index);
    _save();
  }

  /// Marque une tâche comme terminée puis persiste.
  void completeTask(String id) {
    final task = getById(id);
    task.complete();
    _save();
  }

  void _load() {
    final file = File(filePath);
    if (!file.existsSync()) {
      return;
    }
    final content = file.readAsStringSync().trim();
    if (content.isEmpty) return;

    try {
      final decoded = jsonDecode(content) as List<dynamic>;
      _tasks
        ..clear()
        ..addAll(decoded
            .map((e) => Task.fromJson(e as Map<String, dynamic>))
            .toList());
    } on FormatException catch (e) {
      throw InvalidTaskException(
          'Le fichier de données "$filePath" est corrompu : ${e.message}');
    }
  }

  void _save() {
    final file = File(filePath);
    final data = _tasks.map((t) => t.toJson()).toList();
    file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(data));
  }
}
