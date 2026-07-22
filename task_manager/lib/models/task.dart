import 'json_serializable.dart';
import 'priority.dart';
import 'simple_task.dart';
import 'urgent_task.dart';

/// Classe abstraite représentant une tâche.
///
/// C'est la classe de base de toute la hiérarchie de tâches.
/// Elle implémente l'interface [JsonSerializable] et impose à ses
/// sous-classes de fournir une description ([describe]) et un
/// "type" utilisé pour la (dé)sérialisation JSON.
abstract class Task implements JsonSerializable {
  final String id;
  String title;
  Priority priority;
  DateTime? dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.priority,
    this.dueDate,
    this.isCompleted = false,
  }) {
    if (title.trim().isEmpty) {
      throw ArgumentError('Le titre d\'une tâche ne peut pas être vide.');
    }
  }

  /// Identifiant du type concret, utilisé pour la sérialisation JSON
  /// et pour recréer le bon objet lors de la désérialisation.
  String get type;

  /// Marque la tâche comme terminée.
  void complete() {
    isCompleted = true;
  }

  /// Description textuelle de la tâche. Chaque sous-classe personnalise
  /// cet affichage (polymorphisme).
  String describe();

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'priority': priority.label,
      'dueDate': dueDate?.toIso8601String(),
      'isCompleted': isCompleted,
      'type': type,
    };
  }

  /// Fabrique qui recrée le bon sous-type de [Task] à partir d'un JSON.
  /// C'est ici que la classe abstraite "choisit" la sous-classe concrète.
  factory Task.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String? ?? 'simple';
    switch (type) {
      case 'urgent':
        return UrgentTask.fromJson(json);
      case 'simple':
      default:
        return SimpleTask.fromJson(json);
    }
  }
}
