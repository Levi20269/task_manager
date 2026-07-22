import 'dart:io';

import 'package:task_manager/exceptions/task_exceptions.dart';
import 'package:task_manager/models/priority.dart';
import 'package:task_manager/models/simple_task.dart';
import 'package:task_manager/models/urgent_task.dart';
import 'package:task_manager/repository/task_repository.dart';

const _dataFile = 'tasks.json';

void main(List<String> arguments) {
  final repo = TaskRepository(_dataFile);

  if (arguments.isEmpty) {
    _printUsage();
    return;
  }

  final command = arguments.first;
  final rest = arguments.skip(1).toList();

  try {
    switch (command) {
      case 'add':
        _handleAdd(repo, rest);
        break;
      case 'list':
        _handleList(repo, rest);
        break;
      case 'complete':
        _handleComplete(repo, rest);
        break;
      case 'delete':
        _handleDelete(repo, rest);
        break;
      case 'help':
      case '--help':
      case '-h':
        _printUsage();
        break;
      default:
        stderr.writeln('Commande inconnue : "$command"');
        _printUsage();
        exitCode = 64;
    }
  } on TaskNotFoundException catch (e) {
    stderr.writeln('Erreur : ${e.message}');
    exitCode = 1;
  } on InvalidTaskException catch (e) {
    stderr.writeln('Erreur : ${e.message}');
    exitCode = 1;
  } on FormatException catch (e) {
    stderr.writeln('Erreur : ${e.message}');
    exitCode = 1;
  } on ArgumentError catch (e) {
    stderr.writeln('Erreur : ${e.message}');
    exitCode = 1;
  }
}

/// Parse les arguments `--clé=valeur` en Map.
Map<String, String> _parseOptions(List<String> args) {
  final options = <String, String>{};
  for (final arg in args) {
    if (arg.startsWith('--') && arg.contains('=')) {
      final idx = arg.indexOf('=');
      final key = arg.substring(2, idx);
      final value = arg.substring(idx + 1);
      options[key] = value;
    }
  }
  return options;
}

void _handleAdd(TaskRepository repo, List<String> rest) {
  if (rest.isEmpty) {
    stderr.writeln(
        'Usage: add "<titre>" --priority=low|medium|high [--due=YYYY-MM-DD] [--urgent[=raison]]');
    exitCode = 64;
    return;
  }

  final title = rest.first;
  final options = _parseOptions(rest.skip(1).toList());

  final id = DateTime.now().microsecondsSinceEpoch.toString();
  final dueDate = options['due'] != null ? DateTime.parse(options['due']!) : null;

  if (options.containsKey('urgent')) {
    final reason = options['urgent']!.isNotEmpty ? options['urgent']! : 'priorité absolue';
    repo.add(UrgentTask(id: id, title: title, reason: reason, dueDate: dueDate));
  } else {
    final priority = Priority.fromString(options['priority'] ?? 'medium');
    repo.add(SimpleTask(id: id, title: title, priority: priority, dueDate: dueDate));
  }

  print('Tâche ajoutée (id: $id).');
}

void _handleList(TaskRepository repo, List<String> rest) {
  final options = _parseOptions(rest);
  var sortBy = SortBy.none;
  if (options['sort'] == 'priority') sortBy = SortBy.priority;
  if (options['sort'] == 'date') sortBy = SortBy.dueDate;

  final tasks = repo.getAll(sortBy: sortBy);
  if (tasks.isEmpty) {
    print('Aucune tâche pour le moment.');
    return;
  }
  for (final task in tasks) {
    print('${task.id}: ${task.describe()}');
  }
}

void _handleComplete(TaskRepository repo, List<String> rest) {
  if (rest.isEmpty) {
    stderr.writeln('Usage: complete <id>');
    exitCode = 64;
    return;
  }
  repo.completeTask(rest.first);
  print('Tâche "${rest.first}" marquée comme terminée.');
}

void _handleDelete(TaskRepository repo, List<String> rest) {
  if (rest.isEmpty) {
    stderr.writeln('Usage: delete <id>');
    exitCode = 64;
    return;
  }
  repo.delete(rest.first);
  print('Tâche "${rest.first}" supprimée.');
}

void _printUsage() {
  print('''
Gestionnaire de tâches (CLI) — usage :

  dart run bin/main.dart add "<titre>" --priority=low|medium|high [--due=YYYY-MM-DD]
  dart run bin/main.dart add "<titre>" --urgent[=raison] [--due=YYYY-MM-DD]
  dart run bin/main.dart list [--sort=priority|date]
  dart run bin/main.dart complete <id>
  dart run bin/main.dart delete <id>
  dart run bin/main.dart help

Exemples :
  dart run bin/main.dart add "Réviser Dart" --priority=high --due=2026-07-25
  dart run bin/main.dart add "Rendre le rapport" --urgent="deadline du client"
  dart run bin/main.dart list --sort=priority
''');
}
