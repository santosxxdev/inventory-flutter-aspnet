import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/storage/token_storage.dart';
import 'models/auth_response.dart';

class AuthRepository {
  AuthRepository({required this.dio, required this.tokenStorage});

  final Dio dio;
  final TokenStorage tokenStorage;

  Future<AuthResponse> login(String username, String password) async {
    final res = await dio.post(ApiConstants.login, data: {
      'username': username,
      'password': password,
    });
    final auth = AuthResponse.fromJson(res.data as Map<String, dynamic>);
    await tokenStorage.save(token: auth.token, username: auth.username);
    return auth;
  }

  Future<AuthResponse> register(
      String username, String email, String password) async {
    final res = await dio.post(ApiConstants.register, data: {
      'username': username,
      'email': email,
      'password': password,
    });
    final auth = AuthResponse.fromJson(res.data as Map<String, dynamic>);
    await tokenStorage.save(token: auth.token, username: auth.username);
    return auth;
  }

  Future<bool> hasValidSession() async {
    final token = await tokenStorage.readToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> logout() => tokenStorage.clear();
}
