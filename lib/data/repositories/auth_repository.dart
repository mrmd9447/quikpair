// lib/data/repositories/auth_repository.dart
import 'package:quikpair/core/services/api_service.dart';
import 'package:quikpair/core/services/local_storage_service.dart';
import 'package:quikpair/data/models/user_model.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  // Login
  Future<UserModel> login({required String email, required String password}) async {
    try {
      final response = await _apiService.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      final token = response['token'] as String;
      final user = UserModel.fromJson(response['user']);

      // Save token and user
      await LocalStorageService.saveToken(token);
      await LocalStorageService.saveUser(user.toJson());
      await LocalStorageService.saveBusinessId(user.businessId);

      return user;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // Register
  Future<UserModel> register({
    required String email,
    required String password,
    required String name,
    required String businessName,
  }) async {
    try {
      final response = await _apiService.post(
        '/auth/register',
        data: {
          'email': email,
          'password': password,
          'name': name,
          'businessName': businessName,
        },
      );

      final token = response['token'] as String;
      final user = UserModel.fromJson(response['user']);

      // Save token and user
      await LocalStorageService.saveToken(token);
      await LocalStorageService.saveUser(user.toJson());
      await LocalStorageService.saveBusinessId(user.businessId);

      return user;
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _apiService.post('/auth/logout', data: {});
      await LocalStorageService.removeToken();
      await LocalStorageService.removeUser();
    } catch (e) {
      // Still clear local storage even if API call fails
      await LocalStorageService.removeToken();
      await LocalStorageService.removeUser();
    }
  }

  // Get current user
  UserModel? getCurrentUser() {
    final userJson = LocalStorageService.getUser();
    if (userJson != null) {
      return UserModel.fromJson(userJson);
    }
    return null;
  }

  // Check if logged in
  bool isLoggedIn() {
    return LocalStorageService.getToken() != null;
  }

  // Refresh token
  Future<void> refreshToken() async {
    try {
      final response = await _apiService.post('/auth/refresh-token', data: {});
      final token = response['token'] as String;
      await LocalStorageService.saveToken(token);
    } catch (e) {
      throw Exception('Token refresh failed: $e');
    }
  }

  // Password reset request
  Future<void> resetPasswordRequest({required String email}) async {
    try {
      await _apiService.post(
        '/auth/forgot-password',
        data: {'email': email},
      );
    } catch (e) {
      throw Exception('Password reset request failed: $e');
    }
  }

  // Verify OTP and reset password
  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      await _apiService.post(
        '/auth/reset-password',
        data: {
          'email': email,
          'otp': otp,
          'newPassword': newPassword,
        },
      );
    } catch (e) {
      throw Exception('Password reset failed: $e');
    }
  }
}
