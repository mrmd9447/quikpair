// lib/core/services/api_service.dart
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  late Dio _dio;
  final logger = Logger();

  // API Base URL - Update this to your backend server
  static const String _baseUrl = 'http://localhost:5000/api';

  ApiService._internal() {
    _initializeDio();
  }

  factory ApiService() {
    return _instance;
  }

  void _initializeDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token to headers
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('auth_token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          logger.i('${options.method} ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          logger.i('Response: ${response.statusCode}');
          return handler.next(response);
        },
        onError: (error, handler) {
          logger.e('Error: ${error.message}');
          return handler.next(error);
        },
      ),
    );
  }

  // GET request
  Future<dynamic> get(String endpoint, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return response.data;
    } catch (e) {
      logger.e('GET Error: $e');
      rethrow;
    }
  }

  // POST request
  Future<dynamic> post(String endpoint, {required dynamic data}) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      return response.data;
    } catch (e) {
      logger.e('POST Error: $e');
      rethrow;
    }
  }

  // PUT request
  Future<dynamic> put(String endpoint, {required dynamic data}) async {
    try {
      final response = await _dio.put(endpoint, data: data);
      return response.data;
    } catch (e) {
      logger.e('PUT Error: $e');
      rethrow;
    }
  }

  // DELETE request
  Future<dynamic> delete(String endpoint) async {
    try {
      final response = await _dio.delete(endpoint);
      return response.data;
    } catch (e) {
      logger.e('DELETE Error: $e');
      rethrow;
    }
  }

  // Upload file
  Future<dynamic> uploadFile(String endpoint, String filePath) async {
    try {
      final file = await _dio.postUri(
        Uri.parse('$_baseUrl/$endpoint'),
        data: FormData.fromMap({
          'file': await MultipartFile.fromFile(filePath),
        }),
      );
      return file.data;
    } catch (e) {
      logger.e('Upload Error: $e');
      rethrow;
    }
  }

  // Update base URL (useful for switching servers)
  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }

  // Get Dio instance for advanced usage
  Dio get dio => _dio;
}
