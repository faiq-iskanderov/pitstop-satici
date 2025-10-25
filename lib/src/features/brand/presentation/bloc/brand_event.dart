import 'package:equatable/equatable.dart';

sealed class BrandEvent extends Equatable {
  const BrandEvent();

  @override
  List<Object?> get props => [];
}

class LoadBrandsEvent extends BrandEvent {
  const LoadBrandsEvent();

}