/// Niveau de priorité d'une tâche.
enum Priority {
  low,
  medium,
  high;

  /// Convertit une chaîne ("low", "medium", "high") en [Priority].
  /// Lève une [FormatException] si la valeur est invalide.
  static Priority fromString(String value) {
    switch (value.toLowerCase().trim()) {
      case 'low':
        return Priority.low;
      case 'medium':
        return Priority.medium;
      case 'high':
        return Priority.high;
      default:
        throw FormatException(
            'Priorité invalide : "$value". Valeurs acceptées : low, medium, high.');
    }
  }

  /// Nom lisible utilisé pour l'affichage et la sérialisation JSON.
  String get label => name;
}
