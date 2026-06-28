import 'package:dio/dio.dart';

import '../models/user.dart';
import '../utils/storage.dart';
import 'api_service.dart';

class AuthService {
  final Dio _dio = ApiService.dio;

  Future<void> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    await _dio.post(
      '/auth/register',
      data: {
        'fullName': fullName,
        'email': email,
        'password': password,
      },
    );
  }

  Future<User> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post(
      '/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );

    final token =
        response.data['token'];

    await Storage.saveToken(token);

    return User.fromJson(
      response.data['user'],
    );
  }

  Future<void> logout() async {
    await Storage.clearToken();
  }
}