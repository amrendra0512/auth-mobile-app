
import 'package:auto_route/auto_route.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'app_router.dart';

class AuthGuard extends AutoRouteGuard {
  final _storage = const FlutterSecureStorage();

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final token = await _storage.read(key: 'access_token');

    if (token != null && token.isNotEmpty) {
      resolver.next(); // allow navigation
    } else {
      router.replace(const AuthRoute()); // redirect to login
    }
  }
}
