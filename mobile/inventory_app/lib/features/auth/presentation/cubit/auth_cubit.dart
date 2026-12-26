import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState());

  final AuthRepository _repository;

  Future<void> checkSession() async {
    final valid = await _repository.hasValidSession();
    emit(state.copyWith(
      status: valid ? AuthStatus.authenticated : AuthStatus.unauthenticated,
    ));
  }

  Future<void> login(String username, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final auth = await _repository.login(username, password);
      emit(state.copyWith(
          status: AuthStatus.authenticated, username: auth.username));
    } on DioException catch (e) {
      emit(state.copyWith(
          status: AuthStatus.unauthenticated, error: _message(e)));
    }
  }

  Future<void> register(String username, String email, String password) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final auth = await _repository.register(username, email, password);
      emit(state.copyWith(
          status: AuthStatus.authenticated, username: auth.username));
    } on DioException catch (e) {
      emit(state.copyWith(
          status: AuthStatus.unauthenticated, error: _message(e)));
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    emit(state.copyWith(status: AuthStatus.unauthenticated));
  }

  String _message(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) return data['message'] as String;
    return 'Something went wrong. Please check your connection.';
  }
}
