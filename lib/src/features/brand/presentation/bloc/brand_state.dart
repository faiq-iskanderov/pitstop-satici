import 'package:equatable/equatable.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/entities/brand_entity.dart';


sealed class BrandState extends Equatable{
  const BrandState();

  @override
  List<Object?> get props => [];
}

class BrandInitial extends BrandState {}

class BrandLoading extends BrandState {}

class BrandSuccess extends BrandState {
  final List<DatumEntity>? brands;

  const BrandSuccess(this.brands);
}

class BrandFailure extends BrandState {
  final String message;

  const BrandFailure({required this.message});
}