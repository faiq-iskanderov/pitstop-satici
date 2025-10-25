import 'package:Pitstop_Partner/src/core/cache/secure_local_storage.dart';

sealed class CheckTokenLocalDatasource {
  Future<String> checkToken(String key);
}

class CheckTokenLocalDataSourceImpl implements CheckTokenLocalDatasource {
  final SecureLocalStorage _secureLocalStorage;
  const CheckTokenLocalDataSourceImpl(this._secureLocalStorage);
  @override
  Future<String> checkToken(String key) {
    return _secureLocalStorage.load(key: key);
  }

}