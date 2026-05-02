import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';

class ApiService {
  final Dio dio;

  ApiService({Dio? dio})
      : dio = dio ?? Dio(BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {'Content-Type': 'application/json'},
        ));

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {dynamic data}) {
    return dio.post(path, data: data);
  }

  Future<Response> patch(String path, {dynamic data}) {
    return dio.patch(path, data: data);
  }

  Future<Response> put(String path, {dynamic data}) {
    return dio.put(path, data: data);
  }

  Future<Response> delete(String path) {
    return dio.delete(path);
  }

  Future<Response> uploadFile(
    String path, {
    required String filePath,
    Map<String, dynamic>? fields,
    Function(int, int)? onSendProgress,
  }) async {
    final formData = FormData.fromMap({
      if (fields != null) ...fields,
      'file': await MultipartFile.fromFile(filePath),
    });
    return dio.post(
      path,
      data: formData,
      onSendProgress: onSendProgress,
    );
  }
}
