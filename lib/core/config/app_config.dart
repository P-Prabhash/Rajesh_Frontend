class AppConfig {
  static const String appName = 'Rajesh Gold & Pawn';
  static const String appVersion = '1.0.0';
  static const String environment = String.fromEnvironment('ENV', defaultValue: 'development');

  static bool get isDevelopment => environment == 'development';
  static bool get isProduction => environment == 'production';
}
