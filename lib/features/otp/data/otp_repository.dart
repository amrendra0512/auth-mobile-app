import 'package:q_hub_mobile/core/constants/api_helper.dart';

import '../../../core/network/api_client.dart';

abstract class OtpRepository {
  Future<void> verifyOtp(String otp);
}

class OtpRepositoryImpl implements OtpRepository {
  final _client = ApiClient.instance.client;

  @override
  Future<void> verifyOtp(String otp) async {
    await _client.post(
      ApiConstants.verifyOtp,
      data: {'otp': otp},
    );
  }
}
