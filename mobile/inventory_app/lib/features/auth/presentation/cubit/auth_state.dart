part of 'auth_cubit.dart';

enum AuthStatus { unknown, authenticated, unauthenticated, loading }

class AuthState extends Equatable {
  const AuthState({this.status = AuthStatus.unknown, this.username, this.error});

  final AuthStatus status;
  final String? username;
  final String? error;

  AuthState copyWith({AuthStatus? status, String? username, String? error}) =>
      AuthState(
        status: status ?? this.status,
        username: username ?? this.username,
        error: error,
      );

  @override
  List<Object?> get props => [status, username, error];
}
