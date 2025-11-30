// lib/core/network/api_handler.dart

import 'package:dio/dio.dart';
import 'api_result.dart';

class ApiHandler {
  static ApiResult<T> handleResponse<T>(
    Response response, {
    T Function(dynamic json)? parser,
  }) {
    try {
      final code = response.statusCode ?? 0;

      // Success HTTP range
      if (code >= 200 && code < 300) {
        if (parser != null) {
          return ApiResult.success(parser(response.data));
        }
        return ApiResult.success(response.data as T);
      }

      return ApiResult.failure(
        ApiError(
          message: "Unexpected response",
          code: code,
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiError(message: "Invalid response format"));
    }
  }

  static ApiResult<T> handleError<T>(DioException e) {
    final res = e.response;

    if (res?.data is Map<String, dynamic>) {
      final body = res!.data as Map<String, dynamic>;
      return ApiResult.failure(ApiError(
        message: body["message"]?.toString() ?? "Unknown error",
        code: body["status"] ?? res.statusCode,
        uid: body["uid"]?.toString(),
      ));
    }

    return ApiResult.failure(ApiError(
      message: _mapDioError(e),
    ));
  }

  static String _mapDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return "Request timed out";

      case DioExceptionType.connectionError:
        return "No internet connection";

      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
        return "Server error";

      default:
        return "Something went wrong";
    }
  }
}
