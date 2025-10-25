import 'package:equatable/equatable.dart';

sealed class CarModelsEvent extends Equatable{
  @override
  List<Object?> get props => [];
}


class LoadCarModelsEvent extends CarModelsEvent {
  final String brandName;
  LoadCarModelsEvent(this.brandName);
}

