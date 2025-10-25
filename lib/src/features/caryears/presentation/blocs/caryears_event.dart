import 'package:equatable/equatable.dart';

sealed class CaryearsEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class LoadCarYearsEvent extends CaryearsEvent {
  final String brandName;
  final String modelName;

  LoadCarYearsEvent({required this.brandName, required this.modelName});
}