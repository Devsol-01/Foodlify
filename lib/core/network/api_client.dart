// lib/core/network/api_client.dart
import 'package:dio/dio.dart';

import '../error/foodlify_server_exceptions.dart';

class ApiClient {
  final Dio _dio;
  ApiClient(this._dio);

  // JSON POST
  Future<Map<String, dynamic>> post(
      String path, {
        Map<String, dynamic>? body,
        Map<String, String>? headers,
        Map<String, dynamic>? query,
      }) async {
    try {
      final resp = await _dio.post<Map<String, dynamic>>(
        path,
        data: body,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      return _okOrThrow(resp);
    } on DioException catch (e) {
      _throwFromDio(e);
    }
  }

  // JSON GET
  Future<Map<String, dynamic>> get(
      String path, {
        Map<String, String>? headers,
        Map<String, dynamic>? query,
      }) async {
    try {
      final resp = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: query,
        options: headers != null ? Options(headers: headers) : null,
      );
      return _okOrThrow(resp);
    } on DioException catch (e) {
      _throwFromDio(e);
    }
  }

  Map<String, dynamic> _okOrThrow(Response<Map<String, dynamic>> resp) {
    final code = resp.statusCode ?? 0;
    if (code >= 200 && code < 300) {
      return resp.data ?? <String, dynamic>{};
    }
    if (code == 401) throw UnauthorizedException('Unauthorized');
    throw ServerException(statusCode: code, message: resp.statusMessage);
  }

  Never _throwFromDio(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      throw TimeoutNetworkException(e.message);
    }
    if (e.type == DioExceptionType.badResponse) {
      final status = e.response?.statusCode ?? 0;
      if (status == 401) throw UnauthorizedException('Unauthorized');
      throw ServerException(statusCode: status, message: e.message);
    }
    if (e.type == DioExceptionType.connectionError) {
      throw NetworkException(e.message);
    }
    // cancel or unknown
    throw NetworkException(e.message);
  }
}