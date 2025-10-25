import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/constants/api_constants.dart';
import 'package:Pitstop_Partner/src/features/initital/data/models/api_login_request_model.dart';

sealed class ApiLoginRemoteDatasource {
  Future<String> login(ApiLoginRequestModel model);
}

class ApiLoginRemoteDatasourceImpl implements ApiLoginRemoteDatasource {
  final ApiHelper _apiHelper;

  ApiLoginRemoteDatasourceImpl(this._apiHelper);

  @override
  Future<String> login(ApiLoginRequestModel model) async {
    try {
      final response = await _apiHelper.execute(
        method: Method.post,
        url: ApiConstants.login,
        data: model.toJson()
      );

      return response.toString();
    } catch (e) {
      return "";
    }
  }

}