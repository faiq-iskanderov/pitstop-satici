import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/constants/api_constants.dart';
import 'package:Pitstop_Partner/src/features/caryears/domain/usecases/car_year_params.dart';

sealed class CarYearsDatasource {
  Future<List<int>> loadCarYears(CarYearParams params);
}

class CarYearsDataSourceImpl implements CarYearsDatasource {
  final ApiHelper _apiHelper;
  const CarYearsDataSourceImpl(this._apiHelper);

  @override
  Future<List<int>> loadCarYears(CarYearParams params) async {
    final result = await _apiHelper.execute(
      method: Method.get,
      url: ApiConstants.loadYears,
      params: {"make": params.brandName, "model": params.modelName},
    );

    if (result is List) {
      return result.map((e) => int.parse(e.toString())).toList();
    } else {
      return [];
    }
  }
}
