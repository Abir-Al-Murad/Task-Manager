import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:taskmanager/app.dart';
import 'package:taskmanager/ui/controllers/auth_controller.dart';
import 'package:taskmanager/ui/screens/SignInScreen.dart';

class NetworkResponse {
  final int statusCode;
  final Map<String, dynamic>? body;
  final bool isSuccess;
  final String? errorMessage;

  NetworkResponse({
    required this.statusCode,
    this.body,
    required this.isSuccess,
    this.errorMessage,
  });
}

class NetworkCaller {
  static const String _defaultErrorMessage = "Something went wrong";
  static const String _unAuthorizeMessage = "Session expired. Please login again.";

  static Future<NetworkResponse> getRequest({required String url}) async {

    try {
      Uri uri = Uri.parse(url);
      final Map<String, String> headers = {
        'token': AuthController.accessToken ?? "",
        'Content-type': 'application/json',
      };
      _logRequest(url, null, headers);

      Response response = await get(uri, headers: headers);
      _logResponse(url, response);

      return _handleResponse(response);
    } catch (e) {
      debugPrint("Network Error: $e");
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: _defaultErrorMessage,
      );
    }
  }

  static Future<NetworkResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
    bool isFromLogin = false,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      final Map<String, String> headers = {
        'Content-type': 'application/json',
        'token': AuthController.accessToken ?? '',
      };
      _logRequest(url, body, headers);

      Response response = await post(
        uri,
        headers: headers,
        body: jsonEncode(body),
      );
      _logResponse(url, response);

      return _handleResponse(response, isFromLogin: isFromLogin);
    } catch (e) {
      debugPrint("Network Error: $e");
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMessage: _defaultErrorMessage,
      );
    }
  }

  static NetworkResponse _handleResponse(Response response, {bool isFromLogin = false}) {
    try {
      final decodedJson = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          body: decodedJson,
        );
      } else if (response.statusCode == 401) {
        if (!isFromLogin) {
          onUnAuthorize();
        }
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMessage: _unAuthorizeMessage,
        );
      } else {
        String errorMessage = decodedJson['message'] ??
            decodedJson['error'] ??
            decodedJson['data'] ??
            _defaultErrorMessage;
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMessage: errorMessage,
        );
      }
    } catch (e) {
      debugPrint("Response parsing error: $e");
      return NetworkResponse(
        statusCode: response.statusCode,
        isSuccess: false,
        errorMessage: _defaultErrorMessage,
      );
    }
  }

  static void _logRequest(String url, dynamic body, Map<String, String>? headers) {
    debugPrint("============REQUEST================\n"
        "URL : $url\n"
        "HEADERS : $headers\n"
        "Body : $body\n"
        "====================================");
  }

  static void _logResponse(String url, Response response) {
    debugPrint("============RESPONSE================\n"
        "URL : $url\n"
        "Status Code: ${response.statusCode}\n"
        "Body : ${response.body}\n"
        "====================================");
  }

  static Future<void> onUnAuthorize() async {
    try {
      await AuthController.clearData();
      if (Task_Manager.navigator.currentContext != null && Task_Manager.navigator.currentContext!.mounted) {
        Navigator.of(Task_Manager.navigator.currentContext!).pushNamedAndRemoveUntil(
          Signinscreen.name,
              (route) => false,
        );
      }
    } catch (e) {
      debugPrint("UnAuthorize error: $e");
    }
  }
}
