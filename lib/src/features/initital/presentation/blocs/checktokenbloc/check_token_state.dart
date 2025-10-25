import 'package:equatable/equatable.dart';

sealed class CheckTokenState extends Equatable {
  const CheckTokenState();

  @override
  List<Object?> get props => [];
}

final class CheckTokenInitial extends CheckTokenState {}

final class CheckTokenSuccessState extends CheckTokenState {}

final class CheckTokenFailureState extends CheckTokenState {
  final String message;

  const CheckTokenFailureState({required this.message});
}
