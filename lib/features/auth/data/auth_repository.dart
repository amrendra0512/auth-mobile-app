// lib/features/auth/data/auth_repository.dart

import 'package:dio/dio.dart';
import 'package:q_hub_mobile/core/constants/api_helper.dart';
import 'package:q_hub_mobile/core/constants/app.message.dart';
import 'package:q_hub_mobile/core/network/api_client.dart';
import 'package:q_hub_mobile/core/network/api_handler.dart';
import 'package:q_hub_mobile/core/network/api_result.dart';

class AuthRepository {
  final Dio _dio = ApiClient.instance.client;

  // LOGIN
  Future<ApiResult<String>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiHelper.url(ApiConstants.login),
        data: {
          "email": email.trim(),
          "password": password,
        },
      );

      return ApiHandler.handleResponse<String>(
        response,
        parser: (json) => json["access_token"] ?? "",
      );
    } on DioException catch (e) {
      return ApiHandler.handleError<String>(e);
    } catch (e) {
      return ApiResult.failure(
        ApiError(message: "${AppMessages.loginFailed}: $e"),
      );
    }
  }

  // SIGNUP
  Future<ApiResult<String>> signup({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiHelper.url(ApiConstants.signup),
        data: {
          "name": name.trim(),
          "email": email.trim(),
          "mobile": mobile.trim(),
          "password": password,
        },
      );

      return ApiHandler.handleResponse<String>(
        response,
        parser: (json) => json["access_token"] ?? "",
      );
    } on DioException catch (e) {
      return ApiHandler.handleError<String>(e);
    } catch (e) {
      return ApiResult.failure(
        ApiError(message: "${AppMessages.signupFailed}: $e"),
      );
    }
  }

  // GOOGLE LOGIN
  Future<ApiResult<String>> googleLogin(String idToken) async {
    try {
      final response = await _dio.post(
        ApiHelper.url(ApiConstants.googleSignIn),
        data: {
          "idToken": idToken,
        },
      );

      return ApiHandler.handleResponse<String>(
        response,
        parser: (json) => json["access_token"] ?? "",
      );
    } on DioException catch (e) {
      return ApiHandler.handleError<String>(e);
    } catch (e) {
      return ApiResult.failure(
        ApiError(message: "${AppMessages.googleLoginFailed}: $e"),
      );
    }
  }
}
