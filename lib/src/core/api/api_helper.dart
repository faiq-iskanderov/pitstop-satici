import 'package:dio/dio.dart';

class ApiHelper {
  final Dio dio;

  ApiHelper(this.dio);

  Future<dynamic> execute({
    required Method method,
    required String url,
    dynamic params,
    dynamic data,
    Options? options,
  }) async {
    try {
      Response? response;
      switch (method) {
        case Method.get:
          response = await dio.get(
            url,
            queryParameters: params,
            options: options,
          );
          break;
        case Method.post:
          response = await dio.post(url, data: data, queryParameters: params);
          break;
        case Method.patch:
          response = await dio.patch(url, data: data);
          break;
        case Method.put:
          response = await dio.put(url, data: data);
          break;
        case Method.delete:
          response = await dio.delete(url, data: data);
          break;
      }
      return _returnResponse(response);
    } catch (e) {
      return {'data': '$e'};
    }
  }

  dynamic _returnResponse(Response response) {
    switch (response.statusCode) {
      case 200: 
        return response.data;
      case 201:
        if (response.data is String) {
          return {"data": response.data};

        }
        return response.data;
      default:
        return {"data": "No content"};
    }
  }
}

enum Method { get, post, patch, put, delete }
