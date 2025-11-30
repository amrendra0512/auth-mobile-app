// lib/core/network/api_client.dart

import 'package:dio/dio.dart';
import 'package:q_hub_mobile/core/constants/api_helper.dart';

class ApiClient {
  ApiClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        contentType: "application/json",
      ),
    );

    // 🔥 Add interceptors later if needed
    // _dio.interceptors.add(InterceptorsWrapper(...));
  }

  static final ApiClient instance = ApiClient._internal();

  late final Dio _dio;

  Dio get client => _dio;
}
