/// Base URL comes from --dart-define. 10.0.2.2 reaches the host PC from the Android emulator.
class ApiConfig {
  static const String baseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:8000');
  static const String apiPrefix = '/api/v1';
  static String get v1 => '$baseUrl$apiPrefix';
}
