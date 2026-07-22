/// Interface générique décrivant les opérations CRUD de base
/// pour n'importe quel type [T]. Utilise les génériques Dart.
abstract interface class Repository<T> {
  void add(T item);
  List<T> getAll();
  T getById(String id);
  void update(T item);
  void delete(String id);
}
