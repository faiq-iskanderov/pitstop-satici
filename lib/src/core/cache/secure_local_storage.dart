import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:Pitstop_Partner/src/core/cache/local_storage.dart';

class SecureLocalStorage implements LocalStorage{
  final FlutterSecureStorage _storage;
  const SecureLocalStorage(this._storage);
  
  @override
  Future<void> delete({required String key}) async {
    await _storage.delete(key: key);

  }
  
  @override
  Future<String> load({required String key}) async {
    final result = await _storage.read(key: key);
    return result ?? "";
  }
  
  @override
  Future<void> save({required String key, required value}) async {
    await _storage.write(key: key, value: value);
    
  }
}