import 'package:dio/dio.dart';

import '../utils/constants.dart';
import '../utils/storage.dart';

class ApiService {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: Constants.baseUrl,
      headers: {
        'Content-Type':
            'application/json',
      },
    ),
  );

  static Future<void> init() async {
    dio.interceptors.clear();

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest:
            (options, handler) async {
          final token =
              await Storage.getToken();

          if (token != null) {
            options.headers[
                'Authorization'] =
                'Bearer $token';
          }

          handler.next(options);
        },
      ),
    );
  }
}