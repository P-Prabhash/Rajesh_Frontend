import 'package:dio/dio.dart';
import '../config/api_config.dart';

class ApiService {
  late final Dio _dio;

  ApiService({Dio? dio}) {
    _dio = dio ??
        Dio(
          BaseOptions(
            baseUrl: ApiConfig.apiBaseUrl,
            connectTimeout: ApiConfig.connectTimeout,
            receiveTimeout: ApiConfig.receiveTimeout,
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        );
  }

  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConfig.loginEndpoint,
        data: {
          'identifier': username,
          'username': username,
          'email': username.contains('@') ? username : '$username@rajeshjewellery.com',
          'password': password,
        },
      );

      final data = response.data;
      if (data is Map<String, dynamic>) {
        return {
          'success': true,
          'message': data['message'] ?? 'Authentication successful.',
          'data': data['data'] ?? data,
        };
      }
      return {'success': true, 'data': data};
    } on DioException catch (e) {
      String errorMessage = 'Invalid username/email or password.';
      if (e.response != null && e.response?.data is Map) {
        final body = e.response?.data as Map;
        if (body['message'] != null) {
          errorMessage = body['message'].toString();
        }
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        errorMessage = 'Unable to connect to server at ${ApiConfig.baseUrl}';
      }

      return {
        'success': false,
        'message': errorMessage,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Unexpected error: ${e.toString()}',
      };
    }
  }

  Future<Map<String, dynamic>> getJewellerySummary() async {
    try {
      Response response;
      try {
        response = await _dio.get('/dashboard/overview');
      } catch (_) {
        try {
          response = await _dio.get('/jewellery/summary');
        } catch (_) {
          response = await _dio.get('/dashboard/summary');
        }
      }
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return {
          'success': true,
          'data': data['data'] ?? data,
        };
      }
      return {'success': true, 'data': data};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': e.message ?? 'Failed to fetch Jewellery summary',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Unexpected error: ${e.toString()}',
      };
    }
  }

  Future<Map<String, dynamic>> getPawnSummary() async {
    try {
      final response = await _dio.get('/pawn/summary');
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return {
          'success': true,
          'data': data['data'] ?? data,
        };
      }
      return {'success': true, 'data': data};
    } on DioException catch (e) {
      return {
        'success': false,
        'message': e.message ?? 'Failed to fetch Pawn summary',
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Unexpected error: ${e.toString()}',
      };
    }
  }
}
