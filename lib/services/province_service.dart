import 'package:dio/dio.dart';

import '../models/province.dart';
import '../models/weather.dart';
import 'api_service.dart';

class ProvinceService {
  final Dio _dio = ApiService.dio;

  Future<List<Province>>
      getProvinces() async {
    final response =
        await _dio.get('/provinces');

    return (response.data as List)
        .map(
          (e) => Province.fromJson(e),
        )
        .toList();
  }

  Future<Weather>
      getLocationWeather(
    int provinceId,
  ) async {
    final response =
        await _dio.get(
      '/provinces/$provinceId/location-weather',
    );

    return Weather.fromJson(
      response.data,
    );
  }
}