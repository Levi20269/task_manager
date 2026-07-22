/// Interface : tout objet qui peut être converti en JSON doit
/// implémenter cette méthode. Ceci est une "interface" au sens Dart :
/// une classe abstraite qui ne contient que des signatures de méthodes.
abstract interface class JsonSerializable {
  Map<String, dynamic> toJson();
}
