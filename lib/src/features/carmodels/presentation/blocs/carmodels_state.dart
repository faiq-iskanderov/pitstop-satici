import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/entities/car_models_entity.dart';

sealed class CarModelsState extends Equatable {
  @override
  List<Object?> get props => [];
}



class CarModelsInitialState extends CarModelsState {}

class CarModelsLoadingState extends CarModelsState {}

class CarModelsSuccessState extends CarModelsState {
  final CarModelsEntity carModelsEntity;
  CarModelsSuccessState(this.carModelsEntity);
}

class CarModelsFailureState extends CarModelsState {
  final String? message;
  CarModelsFailureState({this.message});
}