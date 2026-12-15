import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiClient {
  static const String _tokenKey = 'auth_bearer_token';
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  late final Dio dio;

  ApiClient({required String baseUrl}) {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (DioException error, handler) {
          // ignore: avoid_print
          print(
            'Dio error [${error.response?.statusCode}] on ${error.requestOptions.path}: ${error.message}',
          );
          handler.next(error);
        },
      ),
    );
  }

  Future<void> setToken(String token) async {
    await _secureStorage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return _secureStorage.read(key: _tokenKey);
  }

  Future<void> clearToken() async {
    await _secureStorage.delete(key: _tokenKey);
  }

  Future<bool> checkHealth() async {
    try {
      final response = await dio.get('/api/v1/health');
      // ignore: avoid_print
      print('GET /api/v1/health status: ${response.statusCode}');
      return response.statusCode == 200;
    } on DioException catch (e) {
      // ignore: avoid_print
      print('GET /api/v1/health failed: ${e.type} - ${e.message}');
      return false;
    }
  }
}