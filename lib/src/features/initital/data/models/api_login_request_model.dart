import 'package:Pitstop_Partner/src/features/initital/domain/entities/api_login_entity.dart';

class ApiLoginRequestModel extends ApiLoginEntity{
  const ApiLoginRequestModel({
    super.apiToken,
    super.apiSecret
  });

  Map<String, dynamic> toJson() => {
    "api_token": apiToken,
    "api_secret": apiSecret
  };

}
