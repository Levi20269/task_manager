import 'priority.dart';
import 'task.dart';

/// Tâche urgente. Hérite de [Task] et force la priorité à [Priority.high].
/// Exemple direct de l'héritage demandé dans les consignes (Task -> UrgentTask).
class UrgentTask extends Task {
  /// Raison pour laquelle la tâche est urgente.
  final String reason;

  UrgentTask({
    required String id,
    required String title,
    required this.reason,
    DateTime? dueDate,
    bool isCompleted = false,
  }) : super(
          id: id,
          title: title,
          priority: Priority.high,
          dueDate: dueDate,
          isCompleted: isCompleted,
        );

  @override
  String get type => 'urgent';

  @override
  String describe() {
    final status = isCompleted ? '[x]' : '[ ]';
    final due = dueDate != null ? ' (échéance : ${_formatDate(dueDate!)})' : '';
    return '$status 🔥 URGENT — $title — raison: $reason$due';
  }

  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json['reason'] = reason;
    return json;
  }

  factory UrgentTask.fromJson(Map<String, dynamic> json) {
    return UrgentTask(
      id: json['id'] as String,
      title: json['title'] as String,
      reason: json['reason'] as String? ?? 'non précisée',
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  static String _formatDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
