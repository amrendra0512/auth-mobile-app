import 'package:q_hub_mobile/core/constants/api_helper.dart';

import '../../../core/network/api_client.dart';

abstract class HomeRepository {
  Future<List<dynamic>> fetchHomeItems();
}

class HomeRepositoryImpl implements HomeRepository {
  final _client = ApiClient.instance.client;

  @override
  Future<List<dynamic>> fetchHomeItems() async {
    final res = await _client.get(ApiConstants.homeFo);
    return res.data as List<dynamic>;
  }
}
