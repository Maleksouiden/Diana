import 'dart:developer' as developer;

/// Logger personnalisé pour l'application
class AppLogger {
  AppLogger._();

  static void debug(String message, [String? tag]) {
    developer.log(
      message,
      name: tag ?? 'AppLogger',
      level: 700, // DEBUG
    );
  }

  static void info(String message, [String? tag]) {
    developer.log(
      message,
      name: tag ?? 'AppLogger',
      level: 800, // INFO
    );
  }

  static void warning(String message, [String? tag]) {
    developer.log(
      message,
      name: tag ?? 'AppLogger',
      level: 900, // WARNING
    );
  }

  static void error(String message, [Object? error, StackTrace? stackTrace, String? tag]) {
    developer.log(
      message,
      name: tag ?? 'AppLogger',
      error: error,
      stackTrace: stackTrace,
      level: 1000, // ERROR
    );
  }
}
