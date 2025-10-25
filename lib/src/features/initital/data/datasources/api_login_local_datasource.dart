import 'package:Pitstop_Partner/src/core/cache/secure_local_storage.dart';

sealed class ApiLoginLocalDatasource {
  Future<bool> writeAccessToken(String? token);
  Future<String> readAccessToken();
}

class ApiLoginLocaldataSourceImpl implements ApiLoginLocalDatasource {
  final SecureLocalStorage _localStorage;

  ApiLoginLocaldataSourceImpl(this._localStorage);
  @override
  Future<String> readAccessToken() async {
    return await _localStorage.load(key: 'token');
  }

  @override
  Future<bool> writeAccessToken(String? token) async {
    try {
      await _localStorage.save(key: 'token', value: token);
      return true;
    } catch (e) {
      return false;
    }
  }

}