import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/constants/api_constants.dart';
import 'package:Pitstop_Partner/src/features/carmodels/data/models/car_models.dart';
import 'package:Pitstop_Partner/src/features/carmodels/domain/usecases/car_models_params.dart';

sealed class CarModelsDatasource {
  Future<CarModels> loadModels(CarModelsParams brandName);
}

class CarModelsDatasourceImpl implements CarModelsDatasource {
  final ApiHelper _apiHelper;

  const CarModelsDatasourceImpl(this._apiHelper);

  @override
  Future<CarModels> loadModels(CarModelsParams brandName) async {
    try {
      final result = await _apiHelper.execute(method: Method.get, url: ApiConstants.loadModels, params: {"make": brandName.brandName});

      return CarModels.fromJson(result);
    } catch (e) {
      rethrow;
    }
  }

}