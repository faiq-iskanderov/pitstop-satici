import 'package:equatable/equatable.dart';

sealed class ApiLoginEvent extends Equatable{
  const ApiLoginEvent();

  @override
  List<Object?> get props => [];
}

class ApiSignInEvent extends ApiLoginEvent {
  final String apiToken;
  final String apiSecret;
  const ApiSignInEvent({required this.apiToken, required this.apiSecret});
}