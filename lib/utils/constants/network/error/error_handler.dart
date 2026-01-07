import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:http/http.dart' as http;



class ErrorHandler {
  static dynamic handleError(dynamic error) {
    if (error is SocketException) {
      return _handleSocketException(error);
    } else if (error is TimeoutException) {
      return _handleTimeoutException(error);
    } else if (error is http.Response) {
      return _handleHttpResponse(error);
    } else if (error is FormatException) {
      return _handleFormatException(error);
    } else {
      return _handleUnknownError(error);
    }
  }

  static Map<String, dynamic> _handleSocketException(SocketException error) {
    debugPrint('Network Error: ${error.message}');
    return _errorResponse(
        'Network error. Please check your internet connection and try again.');
  }

  static Map<String, dynamic> _handleTimeoutException(TimeoutException error) {
    debugPrint('Timeout Error: ${error.message}');
    return _errorResponse('Request timed out. Please try again later.');
  }

  static Map<String, dynamic> _handleHttpResponse(http.Response response) {
    debugPrint('HTTP Error: ${response.statusCode} - ${response.body}');
    switch (response.statusCode) {
      case 400:
        return _errorResponse('Bad request. Please check your input.');
      case 401:
        return _errorResponse('Unauthorized access. Please log in again.');
      case 403:
        return _errorResponse('Access denied. You do not have permission.');
      case 404:
        return _errorResponse('Resource not found. Please try again.');
      case 500:
        return _errorResponse('Server error. Please try again later.');
      default:
        return _errorResponse('Unexpected error occurred. Please try again.');
    }
  }

  static Map<String, dynamic> _handleFormatException(FormatException error) {
    debugPrint('Format Error: ${error.message}');
    return _errorResponse('Invalid response format. Please try again.');
  }

  static Map<String, dynamic> _handleUnknownError(dynamic error) {
    debugPrint('Unknown Error: $error');
    return _errorResponse('An unexpected error occurred. Please try again.');
  }

  static Map<String, dynamic> _errorResponse(String message) {
    // EasyLoading.showError(message);
   // ToastHelper.showTopToast(message);
    return {'success': false, 'message': message};
  }
}
