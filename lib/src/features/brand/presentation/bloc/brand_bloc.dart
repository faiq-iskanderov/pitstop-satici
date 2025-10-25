import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Pitstop_Partner/src/features/brand/domain/usecases/brand_usecase.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_event.dart';
import 'package:Pitstop_Partner/src/features/brand/presentation/bloc/brand_state.dart';

class BrandBloc extends Bloc<BrandEvent, BrandState> {
  final BrandUsecase _brandUsecase;

  BrandBloc(this._brandUsecase) : super(BrandInitial()) {
    on<LoadBrandsEvent>(_loadBrands);
  }

  Future _loadBrands(BrandEvent event, Emitter emit) async {
    emit(BrandLoading());
    final response = await _brandUsecase.call(null);

    response.fold(
      (l) => emit(BrandFailure(message: l.toString())),
      (r) => emit(BrandSuccess(r.data)),
    );
  }
}
