import 'package:equatable/equatable.dart';

sealed class CheckTokenEvent extends Equatable{
  const CheckTokenEvent();

  @override
  List<Object?> get props => [];
}


final class TokenCheckEvent extends CheckTokenEvent {
  final String key;
  const TokenCheckEvent({required this.key});
}