import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/constants/api_constants.dart';

class ApiService {
  late Dio _dio;

  ApiService({Dio? dio})
      : _dio = dio ?? Dio(BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {'Content-Type': 'application/json'},
        ));

  void setToken(String? token) {
    if (token != null) {
      _dio.options.headers['Authorization'] = 'Bearer $token';
      debugPrint('[Api] setToken: token set');
    } else {
      _dio.options.headers.remove('Authorization');
      debugPrint('[Api] setToken: token cleared');
    }
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    debugPrint('[Api] GET ${ApiConstants.baseUrl}$path');
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      debugPrint('[Api] GET $path: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      debugPrint('[Api] GET $path: ERROR ${e.type} - ${e.message}');
      debugPrint('[Api] GET $path: response = ${e.response?.data}');
      rethrow;
    }
  }

  Future<Response> post(String path, {dynamic data}) async {
    debugPrint('[Api] POST ${ApiConstants.baseUrl}$path');
    try {
      final response = await _dio.post(path, data: data);
      debugPrint('[Api] POST $path: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      debugPrint('[Api] POST $path: ERROR ${e.type} - ${e.message}');
      debugPrint('[Api] POST $path: response = ${e.response?.data}');
      rethrow;
    }
  }

  Future<Response> patch(String path, {dynamic data}) async {
    debugPrint('[Api] PATCH ${ApiConstants.baseUrl}$path');
    try {
      final response = await _dio.patch(path, data: data);
      debugPrint('[Api] PATCH $path: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      debugPrint('[Api] PATCH $path: ERROR ${e.type} - ${e.message}');
      debugPrint('[Api] PATCH $path: response = ${e.response?.data}');
      rethrow;
    }
  }

  Future<Response> put(String path, {dynamic data}) async {
    debugPrint('[Api] PUT ${ApiConstants.baseUrl}$path');
    try {
      final response = await _dio.put(path, data: data);
      debugPrint('[Api] PUT $path: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      debugPrint('[Api] PUT $path: ERROR ${e.type} - ${e.message}');
      debugPrint('[Api] PUT $path: response = ${e.response?.data}');
      rethrow;
    }
  }

  Future<Response> delete(String path) async {
    debugPrint('[Api] DELETE ${ApiConstants.baseUrl}$path');
    try {
      final response = await _dio.delete(path);
      debugPrint('[Api] DELETE $path: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      debugPrint('[Api] DELETE $path: ERROR ${e.type} - ${e.message}');
      debugPrint('[Api] DELETE $path: response = ${e.response?.data}');
      rethrow;
    }
  }

  Future<Response> uploadFile(
    String path, {
    required String filePath,
    Map<String, dynamic>? fields,
    Function(int, int)? onSendProgress,
  }) async {
    debugPrint('[Api] UPLOAD ${ApiConstants.baseUrl}$path');
    try {
      final formData = FormData.fromMap({
        if (fields != null) ...fields,
        'file': await MultipartFile.fromFile(filePath),
      });
      final response = await _dio.post(
        path,
        data: formData,
        onSendProgress: onSendProgress,
      );
      debugPrint('[Api] UPLOAD $path: ${response.statusCode}');
      return response;
    } on DioException catch (e) {
      debugPrint('[Api] UPLOAD $path: ERROR ${e.type} - ${e.message}');
      debugPrint('[Api] UPLOAD $path: response = ${e.response?.data}');
      rethrow;
    }
  }
}
