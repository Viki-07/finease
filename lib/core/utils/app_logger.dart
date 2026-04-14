import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

enum LogLevel { debug, info, warn, error }

class AppLogger {
  AppLogger._();
  static final AppLogger I = AppLogger._();

  bool enabled = kDebugMode;
  LogLevel minLevel = LogLevel.debug;

  void log(LogLevel level, String message, {Object? error, StackTrace? stackTrace}) {
    if (!enabled) return;
    if (level.index < minLevel.index) return;
    final ts = DateTime.now().toIso8601String();
    final tag = level.name.toUpperCase();
    final body = error == null ? message : "$message | $error";
    debugPrint('[' + ts + '][' + tag + '] ' + body);
    if (stackTrace != null) {
      debugPrint(stackTrace.toString());
    }
  }

  void d(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.debug, message, error: error, stackTrace: stackTrace);
  void i(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.info, message, error: error, stackTrace: stackTrace);
  void w(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.warn, message, error: error, stackTrace: stackTrace);
  void e(String message, {Object? error, StackTrace? stackTrace}) =>
      log(LogLevel.error, message, error: error, stackTrace: stackTrace);
}

final appLogger = AppLogger.I;
