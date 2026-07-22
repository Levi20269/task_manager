/// Exception levée lorsqu'une tâche demandée n'existe pas dans le dépôt.
class TaskNotFoundException implements Exception {
  final String message;
  TaskNotFoundException(this.message);

  @override
  String toString() => 'TaskNotFoundException: $message';
}

/// Exception levée lorsqu'une tâche est invalide
/// (id dupliqué, titre vide, données corrompues, etc.).
class InvalidTaskException implements Exception {
  final String message;
  InvalidTaskException(this.message);

  @override
  String toString() => 'InvalidTaskException: $message';
}
