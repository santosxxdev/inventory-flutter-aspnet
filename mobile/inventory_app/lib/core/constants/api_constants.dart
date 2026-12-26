class ApiConstants {
  // Android emulator maps the host machine's localhost to 10.0.2.2.
  // - iOS simulator / desktop / web:  http://localhost:5000/api
  // - Android emulator:               http://10.0.2.2:5000/api
  // - Real device / deployed backend: https://your-backend-host/api
  static const String baseUrl = 'http://10.0.2.2:5000/api';

  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String products = '/products';
  static const String categories = '/categories';
}
