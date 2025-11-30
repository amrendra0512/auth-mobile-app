import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../features/splash/presentation/splash_page.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/signup_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/otp/presentation/otp_page.dart';
import '../../features/dashboard/presentation/dashboard_page.dart';
import 'auth_guard.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  final authGuard = AuthGuard();

  @override
  List<AutoRoute> get routes => [
        // ---------------- INITIAL ----------------
        AutoRoute(page: SplashRoute.page, initial: true),

        // ---------------- AUTH ROUTES ----------------
        AutoRoute(page: AuthRoute.page),
        AutoRoute(page: SignupRoute.page), // ✅ Added Signup Page route

        // ---------------- PROTECTED ROUTES ----------------
        AutoRoute(page: HomeRoute.page, guards: [authGuard]),
        AutoRoute(page: DashboardRoute.page, guards: [authGuard]),

        // ---------------- OTHERS ----------------
        AutoRoute(page: OtpRoute.page),
      ];
}
