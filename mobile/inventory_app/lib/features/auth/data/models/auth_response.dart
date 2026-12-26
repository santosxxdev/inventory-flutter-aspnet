class AuthResponse {
  const AuthResponse({
    required this.username,
    required this.email,
    required this.role,
    required this.token,
    required this.expiresAt,
  });

  final String username;
  final String email;
  final String role;
  final String token;
  final DateTime expiresAt;

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
        username: json['username'] as String,
        email: json['email'] as String,
        role: json['role'] as String,
        token: json['token'] as String,
        expiresAt: DateTime.parse(json['expiresAt'] as String),
      );
}
