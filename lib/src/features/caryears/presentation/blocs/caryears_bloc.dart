import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/usecases/car_year_params.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/usecases/car_year_usecase.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_event.dart';
import 'package:Pitstop_Partner/src/features/caryears/presentation/blocs/caryears_state.dart';

class CaryearsBloc extends Bloc<CaryearsEvent, CaryearsState>{
  final CarYearUsecase _carYearUsecase;
  
  CaryearsBloc(this._carYearUsecase): super(CarYearsInitialState()) {
    on(_loadCarYears);
  }

  Future _loadCarYears(LoadCarYearsEvent event, Emitter emitter) async {
    emitter(CarYearsLoadingState());
    final response = await _carYearUsecase.call(CarYearParams(brandName: event.brandName, modelName: event.modelName));
    response.fold((l) {
      emitter(CarYearsFailureState(l.toString()));
    }, (r) {
      emitter(CarYearsSuccessState(r));
    });
  }
}