import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static Future<dynamic> postRequest({
    required String url,
    required Map<String, dynamic> data,
    bool isFormUrlEncoded = false,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: data,
        options: Options(
          contentType: isFormUrlEncoded
              ? Headers.formUrlEncodedContentType
              : Headers.jsonContentType,
        ),
      );

      return response.data is String ? jsonDecode(response.data) : response.data;
    } on DioException catch (e) {
      throw Exception(e.message ?? "API call failed");
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }
}

