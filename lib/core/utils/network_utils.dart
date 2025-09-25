import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import 'logger.dart';

/// A utility class for handling network operations.
class NetworkUtils {
  // Private constructor to prevent instantiation
  NetworkUtils._();

  // Dio instance for HTTP requests
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.getEnv('API_BASE_URL', fallback: ''),
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) => status! < 500, // Consider status < 500 as success
    ),
  );

  /// Initialize the network utility
  static void initialize({String? baseUrl, Map<String, dynamic>? headers}) {
    if (baseUrl != null) {
      _dio.options.baseUrl = baseUrl;
    }
    
    if (headers != null) {
      _dio.options.headers.addAll(headers);
    }

    // Add interceptors
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Log the request
          Logger.network(
            '${options.method} ${options.uri}',
            method: options.method,
            headers: options.headers,
            body: options.data,
          );
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // Log the response
          Logger.network(
            '${response.requestOptions.method} ${response.requestOptions.uri}',
            method: response.requestOptions.method,
            statusCode: response.statusCode,
            headers: response.headers.map,
            body: response.data,
          );
          return handler.next(response);
        },
        onError: (DioException error, handler) {
          // Log the error
          Logger.apiError(
            '${error.requestOptions.method} ${error.requestOptions.uri}',
            error: error.message,
            method: error.requestOptions.method,
            statusCode: error.response?.statusCode,
            requestHeaders: error.requestOptions.headers,
            requestBody: error.requestOptions.data,
            responseBody: error.response?.data,
            stackTrace: error.stackTrace,
          );
          return handler.next(error);
        },
      ),
    );
  }

  /// Check if the device has an internet connection
  static Future<bool> hasInternetConnection() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        return false;
      }
      
      // Additional check to verify internet connectivity
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      Logger.e('Error checking internet connection', error: e);
      return false;
    }
  }

  /// Make a GET request
  static Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
  }) async {
    return _request(
      'GET',
      path,
      queryParameters: queryParameters,
      headers: headers,
      requireAuth: requireAuth,
    );
  }

  /// Make a POST request
  static Future<Map<String, dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
  }) async {
    return _request(
      'POST',
      path,
      data: data,
      queryParameters: queryParameters,
      headers: headers,
      requireAuth: requireAuth,
    );
  }

  /// Make a PUT request
  static Future<Map<String, dynamic>> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
  }) async {
    return _request(
      'PUT',
      path,
      data: data,
      queryParameters: queryParameters,
      headers: headers,
      requireAuth: requireAuth,
    );
  }

  /// Make a PATCH request
  static Future<Map<String, dynamic>> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
  }) async {
    return _request(
      'PATCH',
      path,
      data: data,
      queryParameters: queryParameters,
      headers: headers,
      requireAuth: requireAuth,
    );
  }

  /// Make a DELETE request
  static Future<Map<String, dynamic>> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
  }) async {
    return _request(
      'DELETE',
      path,
      data: data,
      queryParameters: queryParameters,
      headers: headers,
      requireAuth: requireAuth,
    );
  }

  /// Generic request method
  static Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
  }) async {
    try {
      // Check internet connection
      final hasConnection = await hasInternetConnection();
      if (!hasConnection) {
        throw const SocketException('No internet connection');
      }

      // Add auth token if required
      final requestHeaders = <String, dynamic>{};
      if (requireAuth) {
        // TODO: Add your auth token logic here
        // final token = await AuthService.getToken();
        // if (token != null) {
        //   requestHeaders['Authorization'] = 'Bearer $token';
        // }
      }

      // Add custom headers
      if (headers != null) {
        requestHeaders.addAll(headers);
      }

      // Make the request
      final response = await _dio.request<dynamic>(
        path,
        data: data is Map ? data : jsonEncode(data),
        queryParameters: queryParameters,
        options: Options(
          method: method,
          headers: requestHeaders,
          responseType: ResponseType.json,
        ),
      );

      // Handle the response
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } on SocketException catch (e) {
      throw NetworkException('No internet connection', e);
    } on FormatException catch (e) {
      throw NetworkException('Invalid data format', e);
    } catch (e) {
      Logger.e('Unexpected error in network request', error: e);
      throw NetworkException('An unexpected error occurred');
    }
  }

  /// Handle the API response
  static Map<String, dynamic> _handleResponse(Response<dynamic> response) {
    final statusCode = response.statusCode ?? 500;
    final responseData = response.data;

    if (statusCode >= 200 && statusCode < 300) {
      if (responseData is Map) {
        return responseData as Map<String, dynamic>;
      } else if (responseData is List) {
        return {'data': responseData};
      } else if (responseData is String) {
        try {
          return jsonDecode(responseData) as Map<String, dynamic>;
        } catch (e) {
          return {'message': responseData};
        }
      } else {
        return {'message': 'Success'};
      }
    } else {
      final errorMessage = _getErrorMessage(responseData, statusCode);
      throw ApiException(
        statusCode: statusCode,
        message: errorMessage,
        response: responseData,
      );
    }
  }

  /// Handle API errors
  static Map<String, dynamic> _handleError(DioException error) {
    if (error.response != null) {
      final statusCode = error.response?.statusCode ?? 500;
      final errorData = error.response?.data;
      final errorMessage = _getErrorMessage(errorData, statusCode);
      
      throw ApiException(
        statusCode: statusCode,
        message: errorMessage,
        response: errorData,
      );
    } else {
      throw NetworkException(
        error.message ?? 'Network error occurred',
        error,
      );
    }
  }

  /// Extract error message from response
  static String _getErrorMessage(dynamic responseData, int statusCode) {
    if (responseData == null) {
      return 'An error occurred';
    }

    if (responseData is String) {
      try {
        final json = jsonDecode(responseData) as Map<String, dynamic>;
        return json['message'] ?? json['error'] ?? 'An error occurred';
      } catch (e) {
        return responseData;
      }
    } else if (responseData is Map) {
      return responseData['message'] ?? 
             responseData['error'] ?? 
             'An error occurred';
    } else {
      return 'An error occurred';
    }
  }

  /// Upload a file
  static Future<Map<String, dynamic>> uploadFile(
    String path, {
    required String filePath,
    String fileField = 'file',
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
    ProgressCallback? onSendProgress,
  }) async {
    try {
      // Check internet connection
      final hasConnection = await hasInternetConnection();
      if (!hasConnection) {
        throw const SocketException('No internet connection');
      }

      // Create form data
      final formData = FormData.fromMap({
        ...?data,
        fileField: await MultipartFile.fromFile(filePath),
      });

      // Add auth token if required
      final requestHeaders = <String, dynamic>{};
      if (requireAuth) {
        // TODO: Add your auth token logic here
        // final token = await AuthService.getToken();
        // if (token != null) {
        //   requestHeaders['Authorization'] = 'Bearer $token';
        // }
      }

      // Add custom headers
      if (headers != null) {
        requestHeaders.addAll(headers);
      }

      // Make the request
      final response = await _dio.post<dynamic>(
        path,
        data: formData,
        queryParameters: queryParameters,
        options: Options(
          headers: requestHeaders,
          responseType: ResponseType.json,
        ),
        onSendProgress: onSendProgress,
      );

      // Handle the response
      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      Logger.e('Error uploading file', error: e);
      throw NetworkException('Failed to upload file');
    }
  }

  /// Download a file
  static Future<String> downloadFile(
    String url, {
    required String savePath,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    bool requireAuth = true,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      // Check internet connection
      final hasConnection = await hasInternetConnection();
      if (!hasConnection) {
        throw const SocketException('No internet connection');
      }

      // Add auth token if required
      final requestHeaders = <String, dynamic>{};
      if (requireAuth) {
        // TODO: Add your auth token logic here
        // final token = await AuthService.getToken();
        // if (token != null) {
        //   requestHeaders['Authorization'] = 'Bearer $token';
        // }
      }

      // Add custom headers
      if (headers != null) {
        requestHeaders.addAll(headers);
      }

      // Make the request
      final response = await _dio.download(
        url,
        savePath,
        queryParameters: queryParameters,
        options: Options(headers: requestHeaders),
        onReceiveProgress: onReceiveProgress,
      );

      // Check if the download was successful
      if (response.statusCode == 200) {
        return savePath;
      } else {
        throw NetworkException('Failed to download file');
      }
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    } catch (e) {
      Logger.e('Error downloading file', error: e);
      throw NetworkException('Failed to download file');
    }
  }

  /// Cancel all pending requests
  static void cancelRequests({CancelToken? cancelToken}) {
    if (cancelToken != null) {
      cancelToken.cancel('Request cancelled');
    } else {
      _dio.close(force: true);
    }
  }
}

/// Custom exception for API errors
class ApiException implements Exception {
  final int statusCode;
  final String message;
  final dynamic response;
  
  ApiException({
    required this.statusCode,
    required this.message,
    this.response,
  });

  @override
  String toString() => 'API Exception: $message (Status: $statusCode)';
}

/// Custom exception for network errors
class NetworkException implements Exception {
  final String message;
  final dynamic cause;
  
  NetworkException(this.message, [this.cause]);
  
  @override
  String toString() => 'Network Exception: $message';
}

/// Custom exception for no internet connection
class NoInternetException implements Exception {
  final String message;
  
  NoInternetException([this.message = 'No internet connection']);
  
  @override
  String toString() => 'NoInternetException: $message';
}
