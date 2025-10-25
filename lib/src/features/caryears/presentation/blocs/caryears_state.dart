import 'package:equatable/equatable.dart';

sealed class CaryearsState extends Equatable{
  @override
  List<Object?> get props => [];
}


class CarYearsInitialState extends CaryearsState{}

class CarYearsLoadingState extends CaryearsState {}

class CarYearsSuccessState extends CaryearsState {
  final List<int> years;
  CarYearsSuccessState(this.years);
}

class CarYearsFailureState extends CaryearsState {
  final String message;
  CarYearsFailureState(this.message);
}