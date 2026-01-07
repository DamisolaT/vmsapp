import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vmsmobileapplication/utils/constants/network/base.dart';
import 'package:xml2json/xml2json.dart';

import 'error/error_handler.dart';

class NetworkHandler {
  final String baseUrl = baseUri;
  int? _timeout;

  int get timeout => _timeout ?? 10;

  Future<String?> getToken() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString('token');
    } catch (e) {
      debugPrint('Error retrieving token: $e');
      return null;
    }
  }

  Future<void> setToken(String token) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      print('toke:$token');
    } catch (e) {
      debugPrint('Error saving token: $e');
    }
  }

  Future<void> clearToken() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      await prefs.remove('userEmail');
    } catch (e) {
      debugPrint('Error clearing token: $e');
    }
  }

  // Future<dynamic> handleResponse(Future<http.Response> future) async {
  //   try {
  //     final response = await future.timeout(Duration(seconds: timeout));
  //     log(response.body);
  //     if (response.statusCode >= 200 && response.statusCode < 403) {
  //       return jsonDecode(response.body);
  //     } else {
  //       return ErrorHandler.handleError('HTTP Error: ${response.statusCode}');
  //     }
  //   } on FormatException {
  //     return ErrorHandler.handleError('Invalid response format');
  //   } on SocketException {
  //     return ErrorHandler.handleError('No internet connection');
  //   } on TimeoutException {
  //     return ErrorHandler.handleError('Request timed out');
  //   } catch (e) {
  //     return ErrorHandler.handleError('Unexpected error: $e');
  //   }
  // }

  Future<dynamic> handleResponse(Future<http.Response> future) async {
    try {
      final response = await future.timeout(Duration(seconds: timeout));

      log(response.statusCode.toString());

      if (response.statusCode >= 200 && response.statusCode < 403) {
        final decoded = response.body.trim().startsWith('<')
            ? () {
                final xml2json = Xml2Json();
                xml2json.parse(response.body);

                return jsonDecode(xml2json.toParker());
              }()
            : jsonDecode(response.body);

        if (decoded is Map<String, dynamic> && decoded.length == 1) {
          return decoded.values.first;
        }

        return decoded;
      } else {
        return ErrorHandler.handleError('HTTP Error: ${response.statusCode}');
      }
    } on FormatException {
      return ErrorHandler.handleError('Invalid response format');
    } on SocketException {
      return ErrorHandler.handleError('No internet connection');
    } on TimeoutException {
      return ErrorHandler.handleError('Request timed out');
    } catch (e) {
      return ErrorHandler.handleError('Unexpected error: $e');
    }
  }

  Future<dynamic> get(String endPoint) async {
    String? token = await getToken();

    // log(token!);
    log('$baseUrl$endPoint');

    return handleResponse(
      http.get(Uri.parse('$baseUrl$endPoint'), headers: _buildHeaders(token)),
    );
  }

  Future<dynamic> post(String endPoint, Map<String, dynamic> data) async {
    String? token = await getToken();

    var base = baseUri;

    log('$baseUrl$endPoint');

    return handleResponse(
      http.post(
        Uri.parse('$base$endPoint'),
        body: json.encode(data),
        headers: _buildHeaders(token),
      ),
    );
  }

  Future<dynamic> put(String endPoint, Map<String, dynamic> data) async {
    String? token = await getToken();
    return handleResponse(
      http.put(
        Uri.parse('$baseUrl$endPoint'),
        body: json.encode(data),
        headers: _buildHeaders(token),
      ),
    );
  }

  Future<dynamic> patch(String endPoint, Map<String, dynamic> data) async {
    String? token = await getToken();
    return handleResponse(
      http.patch(
        Uri.parse('$baseUrl$endPoint'),
        body: json.encode(data),
        headers: _buildHeaders(token),
      ),
    );
  }

  Future<dynamic> delete(String endPoint) async {
    String? token = await getToken();
    return handleResponse(
      http.delete(
        Uri.parse('$baseUrl$endPoint'),
        headers: _buildHeaders(token),
      ),
    );
  }

  Future<String?> uploadMultipart(String endPoint, File imageFile) async {
    String? token = await getToken();
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl$endPoint'),
      );
      request.headers.addAll({'Authorization': 'Bearer $token'});
      request.files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(responseData);
        return jsonResponse['data']['src'];
      } else {
        EasyLoading.showToast(
          'File upload failed',
          toastPosition: EasyLoadingToastPosition.bottom,
        );
        return null;
      }
    } on SocketException {
      return ErrorHandler.handleError('No internet connection');
    } on TimeoutException {
      return ErrorHandler.handleError('Upload timed out');
    } catch (e) {
      debugPrint('Upload error: $e');
      return null;
    }
  }

  Map<String, String> _buildHeaders(String? token) {
    String platform = 'ADMIn';
    print(platform);

    return {
      if (token != null) 'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
      'platform': platform,
    };
  }
}

NetworkHandler get networkHandler => NetworkHandler();
