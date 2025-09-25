import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter/foundation.dart';

/// A utility class for logging messages with different severity levels.
class Logger {
  static const String _tag = 'MyLifeManager';

  /// Log a verbose message (only in debug mode)
  static void v(dynamic message, {String? tag}) {
    if (kDebugMode) {
      developer.log(
        message?.toString() ?? 'null',
        name: tag ?? _tag,
        level: 0,
        time: DateTime.now(),
      );
    }
  }

  /// Log a debug message (only in debug mode)
  static void d(dynamic message, {String? tag}) {
    if (kDebugMode) {
      developer.log(
        '🐛 ${message?.toString() ?? 'null'}',
        name: tag ?? _tag,
        level: 1,
        time: DateTime.now(),
      );
    }
  }

  /// Log an info message
  static void i(dynamic message, {String? tag}) {
    developer.log(
      'ℹ️ ${message?.toString() ?? 'null'}',
      name: tag ?? _tag,
      level: 2,
      time: DateTime.now(),
    );
  }

  /// Log a warning message
  static void w(
    dynamic message, {
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      '⚠️ ${message?.toString() ?? 'null'}',
      name: tag ?? _tag,
      level: 3,
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log an error message
  static void e(
    dynamic message, {
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      '❌ ${message?.toString() ?? 'null'}',
      name: tag ?? _tag,
      level: 4,
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );

    // In release mode, you might want to send the error to a crash reporting service
    if (!kDebugMode) {
      // TODO: Implement crash reporting service integration
      // Example: Sentry.captureException(error, stackTrace: stackTrace);
    }
  }

  /// Log network request
  static void network(
    String url, {
    String method = 'GET',
    Map<String, dynamic>? headers,
    dynamic body,
    dynamic response,
    int? statusCode,
    String? tag,
  }) {
    if (!kDebugMode) return;

    final buffer = StringBuffer();
    buffer.writeln('🌐 $method $url');
    
    if (headers != null && headers.isNotEmpty) {
      buffer.writeln('📝 Headers:');
      headers.forEach((key, value) => buffer.writeln('   $key: $value'));
    }
    
    if (body != null) {
      buffer.writeln('📦 Body:');
      buffer.writeln('   $body');
    }
    
    if (response != null) {
      buffer.writeln('📥 Response (${statusCode ?? 'N/A'}):');
      buffer.writeln('   $response');
    }

    developer.log(
      buffer.toString(),
      name: tag ?? '${_tag}_Network',
      level: 1, // Debug level
      time: DateTime.now(),
    );
  }

  /// Log API error
  static void apiError(
    String url,
    dynamic error, {
    String method = 'GET',
    Map<String, dynamic>? requestHeaders,
    dynamic requestBody,
    dynamic responseBody,
    int? statusCode,
    StackTrace? stackTrace,
    String? tag,
  }) {
    final buffer = StringBuffer();
    buffer.writeln('🚨 API Error: $method $url');
    
    if (statusCode != null) {
      buffer.writeln('Status Code: $statusCode');
    }
    
    if (error != null) {
      buffer.writeln('Error: $error');
    }
    
    if (requestHeaders != null && requestHeaders.isNotEmpty) {
      buffer.writeln('Request Headers:');
      requestHeaders.forEach((key, value) => buffer.writeln('   $key: $value'));
    }
    
    if (requestBody != null) {
      buffer.writeln('Request Body:');
      buffer.writeln('   $requestBody');
    }
    
    if (responseBody != null) {
      buffer.writeln('Response Body:');
      buffer.writeln('   $responseBody');
    }

    developer.log(
      buffer.toString(),
      name: tag ?? '${_tag}_API_Error',
      level: 4, // Error level
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );

    // In release mode, you might want to send the error to a crash reporting service
    if (!kDebugMode) {
      // TODO: Implement crash reporting service integration
      // Example: Sentry.captureException(error, stackTrace: stackTrace);
    }
  }

  /// Log file operations
  static void fileOperation(
    String operation,
    String path, {
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    final message = '📂 $operation: $path';
    
    if (error != null) {
      e(message, tag: tag, error: error, stackTrace: stackTrace);
    } else if (kDebugMode) {
      d(message, tag: tag);
    }
  }

  /// Log database operations
  static void database(
    String operation, {
    String? table,
    dynamic data,
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    final buffer = StringBuffer('💾 $operation');
    
    if (table != null) {
      buffer.write(' on $table');
    }
    
    if (data != null) {
      buffer.writeln(':');
      buffer.writeln('   $data');
    }

    if (error != null) {
      e(buffer.toString(), tag: tag, error: error, stackTrace: stackTrace);
    } else if (kDebugMode) {
      d(buffer.toString(), tag: tag);
    }
  }

  /// Log performance metrics
  static void performance(
    String operation,
    Duration duration, {
    String? tag,
    Map<String, dynamic>? extra,
  }) {
    final buffer = StringBuffer('⏱️ $operation took ${duration.inMilliseconds}ms');
    
    if (extra != null && extra.isNotEmpty) {
      buffer.writeln(':');
      extra.forEach((key, value) => buffer.writeln('   $key: $value'));
    }

    if (kDebugMode) {
      d(buffer.toString(), tag: tag);
    } else {
      i(buffer.toString(), tag: tag);
    }
  }
}
