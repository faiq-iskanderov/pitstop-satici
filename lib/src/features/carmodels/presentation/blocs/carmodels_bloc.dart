import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_params.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_usecase.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_event.dart';
import 'package:Pitstop_Partner/src/features/carmodels/presentation/blocs/carmodels_state.dart';

class CarmodelsBloc extends Bloc<CarModelsEvent, CarModelsState> {
  final CarModelsUsecase _carModelsUsecase;
  CarmodelsBloc(this._carModelsUsecase) : super(CarModelsInitialState()) {
    on<LoadCarModelsEvent>(_loadModels);
  }

  Future _loadModels(LoadCarModelsEvent event, Emitter emitter) async {
    emitter(CarModelsLoadingState());
    final response = await _carModelsUsecase.call(
      CarModelsParams(event.brandName),
    );
    response.fold(
      (l) {
        emitter(CarModelsFailureState(message: l.toString()));},
      (r) {
        emitter(CarModelsSuccessState(r));
      },
    );
  }
}
