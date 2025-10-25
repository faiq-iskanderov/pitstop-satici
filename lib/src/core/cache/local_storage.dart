abstract class LocalStorage<T> {
  Future<void> save({required String key, required dynamic value});
  Future<String> load({required String key});
  Future<void> delete({required String key});
}