import 'package:dio/dio.dart';

import '../api_config.dart';

class ApiException implements Exception {
  ApiException(this.message, [this.statusCode]);

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// Shared Dio client + error mapping. Concrete services extend this class.
class BaseApiService {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConfig.v1,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 45),
    headers: {'Accept': 'application/json'},
  ));

  Future<T> request<T>(Future<Response<dynamic>> Function(Dio dio) call, T Function(dynamic data) parse) async {
    try {
      final response = await call(_dio);
      return parse(response.data);
    } on DioException catch (e) {
      throw ApiException(_message(e), e.response?.statusCode);
    }
  }

  String _message(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['detail'] != null) {
      final detail = data['detail'];
      return detail is String ? detail : detail.toString();
    }
    return e.message ?? 'Network error';
  }
}
