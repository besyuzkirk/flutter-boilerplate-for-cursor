class AppConfig {
  // App configuration constants
  static const bool isDebugMode = bool.fromEnvironment('DEBUG', defaultValue: true);
  static const String environment = String.fromEnvironment('ENV', defaultValue: 'dev');
  
  // API Configuration
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Private constructor
  AppConfig._();
}

