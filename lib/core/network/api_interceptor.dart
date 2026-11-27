import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../storage/token_storage.dart';

class ApiInterceptor extends Interceptor {
  final TokenStorage _tokenStorage;

  ApiInterceptor({TokenStorage? tokenStorage})
      : _tokenStorage = tokenStorage ?? TokenStorage();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _tokenStorage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    debugPrint('🌐 [FRONTEND API REQUEST] ${options.method} ${options.uri}');
    if (options.data != null) {
      debugPrint('📦 [FRONTEND API PAYLOAD] ${options.data}');
    }
    if (options.queryParameters.isNotEmpty) {
      debugPrint('🔍 [FRONTEND API QUERY PARAMS] ${options.queryParameters}');
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    debugPrint('✅ [FRONTEND API RESPONSE ${response.statusCode}] ${response.requestOptions.method} ${response.requestOptions.path}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    debugPrint('❌ [FRONTEND API ERROR ${err.response?.statusCode ?? "NET_ERR"}] ${err.requestOptions.method} ${err.requestOptions.path} -> ${err.message}');
    if (err.response?.data != null) {
      debugPrint('⚠️ [FRONTEND API ERROR DETAILS] ${err.response?.data}');
    }

    // If token expired (401), attempt refresh once
    if (err.response?.statusCode == 401) {
      final refreshToken = await _tokenStorage.getRefreshToken();
      if (refreshToken != null && refreshToken.isNotEmpty) {
        // Attempt refresh
      }
    }
    super.onError(err, handler);
  }
}
