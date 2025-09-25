import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  // Singleton pattern
  static final AppConfig _instance = AppConfig._internal();
  factory AppConfig() => _instance;
  AppConfig._internal();

  // App Info
  String get appName => dotenv.get('APP_NAME', fallback: 'My Life Manager');
  String get appVersion => dotenv.get('APP_VERSION', fallback: '1.0.0');

  // Feature Flags
  bool get enableAnalytics => dotenv.get('ENABLE_ANALYTICS', fallback: 'false') == 'true';
  bool get enableCrashReporting => dotenv.get('ENABLE_CRASH_REPORTING', fallback: 'false') == 'true';
  
  // Security
  bool get enableBiometrics => dotenv.get('ENABLE_BIOMETRICS', fallback: 'true') == 'true';
  bool get enablePinCode => dotenv.get('ENABLE_PIN_CODE', fallback: 'true') == 'true';
  
  // UI Settings
  String get defaultTheme => dotenv.get('DEFAULT_THEME', fallback: 'system');
  bool get animationEnabled => dotenv.get('ANIMATION_ENABLED', fallback: 'true') == 'true';
  
  // File Storage
  int get maxUploadSizeMB => int.tryParse(dotenv.get('MAX_UPLOAD_SIZE_MB', fallback: '10')) ?? 10;
  List<String> get supportedFileTypes => 
      dotenv.get('SUPPORTED_FILE_TYPES', fallback: 'pdf,doc,docx,xls,xlsx,ppt,pptx,txt,jpg,jpeg,png')
          .split(',')
          .map((e) => e.trim())
          .toList();
  
  // Localization
  String get defaultLocale => dotenv.get('DEFAULT_LOCALE', fallback: 'en');
  List<String> get supportedLocales => 
      dotenv.get('SUPPORTED_LOCALES', fallback: 'en')
          .split(',')
          .map((e) => e.trim())
          .toList();
  
  // Initialize the configuration
  static Future<void> initialize() async {
    await dotenv.load(fileName: '.env');
  }
  
  // Helper method to get any env variable
  static String getEnv(String key, {String fallback = ''}) {
    return dotenv.get(key, fallback: fallback);
  }
}
