import 'dart:io';

import 'package:Pitstop_Partner/src/core/api/api_helper.dart';
import 'package:Pitstop_Partner/src/core/constants/api_constants.dart';
import 'package:Pitstop_Partner/src/features/brand/data/models/brand_model.dart';

sealed class BrandRemoteDatasource {
    Future<BrandModel> loadBrands();
}

class BrandRemoteDataSourceImpl implements BrandRemoteDatasource {

  final ApiHelper _apiHelper;

  BrandRemoteDataSourceImpl(this._apiHelper);
  @override
  Future<BrandModel> loadBrands() async {
    try {
      final response = await _apiHelper.execute(method: Method.get, url: ApiConstants.loadBrands);
      
      return BrandModel.fromJson(response);
    } catch (e) {
      throw SocketException("Error occured");
    } 
  }

}