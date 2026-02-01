import 'package:dio/dio.dart';
import 'package:hungry/core/utils/pref_helper.dart';

class Dioclinet {
  Dioclinet()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://sonic-zdi0.onrender.com/api',
            headers: const {'Content-Type': 'application/json'},
            connectTimeout: const Duration(seconds: 12),
            receiveTimeout: const Duration(seconds: 12),
            sendTimeout: const Duration(seconds: 12),
          ),
        ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await PrefHelper.getToken();
          final hasValidToken =
              token != null && token.trim().isNotEmpty && token.trim() != 'guest';

          if (hasValidToken) {
            options.headers['Authorization'] = 'Bearer $token';
          } else {
            options.headers.remove('Authorization');
          }
          return handler.next(options);
        },
      ),
    );
  }

  final Dio _dio;

  Dio get dio => _dio;
}
