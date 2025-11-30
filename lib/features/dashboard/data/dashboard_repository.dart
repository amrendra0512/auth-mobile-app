// lib/features/dashboard/data/dashboard_repository.dart

import 'package:dio/dio.dart';
import 'package:q_hub_mobile/core/constants/api_helper.dart';
import 'package:q_hub_mobile/core/constants/app.message.dart';
import 'package:q_hub_mobile/core/network/api_client.dart';
import 'package:q_hub_mobile/core/network/api_handler.dart';
import 'package:q_hub_mobile/core/network/api_result.dart';

abstract class DashboardRepository {
  Future<ApiResult<Map<String, dynamic>>> fetchDashboard();
}

class DashboardRepositoryImpl implements DashboardRepository {
  final Dio _client = ApiClient.instance.client;

  @override
  Future<ApiResult<Map<String, dynamic>>> fetchDashboard() async {
    try {
      final response = await _client.get(
        ApiHelper.url(ApiConstants.dashboard),
      );

      return ApiHandler.handleResponse<Map<String, dynamic>>(
        response,
        parser: (json) => json as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      return ApiHandler.handleError<Map<String, dynamic>>(e);
    } catch (e) {
      return ApiResult.failure(
        ApiError(message: "${AppMessages.dashboardLoadFailed}: $e"),
      );
    }
  }
}
