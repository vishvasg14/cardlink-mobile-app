import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../core/constants/api_constants.dart';

class AuthService {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  AuthService({Dio? dio, FlutterSecureStorage? storage})
      : _dio = dio ?? Dio(),
        _storage = storage ?? const FlutterSecureStorage();

  FlutterSecureStorage get storage => _storage;

  Future<void> saveToken(String token) async {
    await _storage.write(key: 'access_token', value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'access_token');
  }

  Future<void> deleteToken() async {
    await _storage.delete(key: 'access_token');
  }

  Future<Response> login(String email, String password) async {
    return await _dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.login}',
      data: {'email': email, 'password': password},
    );
  }

  Future<Response> register(String email, String password, String fullName) async {
    return await _dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.register}',
      data: {'email': email, 'password': password, 'fullName': fullName},
    );
  }

  Future<Response> getMe() async {
    final token = await getToken();
    return await _dio.get(
      '${ApiConstants.baseUrl}${ApiConstants.me}',
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
  }

  Future<Response> resetPassword(String email) async {
    return await _dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.resetPassword}',
      data: {'email': email},
    );
  }
}
