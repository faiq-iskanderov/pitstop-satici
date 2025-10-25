import 'package:equatable/equatable.dart';

sealed class ApiLoginState extends Equatable{
  const ApiLoginState();

  @override
  List<Object?> get props => [];
}


final class ApiLoginInitial extends ApiLoginState {}

final class ApiLoginLoadingState extends ApiLoginState{}

final class ApiLoginSuccessState extends ApiLoginState {
  final String token;
  const ApiLoginSuccessState(this.token);
}

final class ApiLoginFailureState extends ApiLoginState {
  final String? message;
  const ApiLoginFailureState(this.message);
} 

