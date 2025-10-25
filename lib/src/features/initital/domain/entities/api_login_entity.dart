import 'package:equatable/equatable.dart';

class ApiLoginEntity extends Equatable {

  final String? apiToken;
  final String? apiSecret;
  const ApiLoginEntity({this.apiToken, this.apiSecret});

  @override
  List<Object?> get props => [apiToken, apiSecret];
}