import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

import 'package:q_hub_mobile/core/constants/app_strings.dart';
import 'package:q_hub_mobile/core/router/app_router.dart';
import 'package:q_hub_mobile/core/widgets/error_toast.dart';
import 'package:q_hub_mobile/core/widgets/success_toast.dart';

class BiometricService {
  BiometricService._();
  static final BiometricService I = BiometricService._();

  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<void> authenticateUser({
    required BuildContext context,
    required bool isLoading,
  }) async {
    if (isLoading) return;

    try {
      final canCheck = await _localAuth.canCheckBiometrics;

      if (!canCheck) {
        return ErrorToast.show(
          context,
          message: AppStrings.bioNotSupported,
        );
      }

      final didAuthenticate = await _localAuth.authenticate(
        localizedReason: AppStrings.bioReason,
        biometricOnly: true,
      );

      if (!didAuthenticate) {
        return ErrorToast.show(
          context,
          message: AppStrings.bioFailed,
        );
      }

      SuccessToast.show(context, AppStrings.bioSuccess);
      context.router.replace(const DashboardRoute());
    } on PlatformException {
      ErrorToast.show(
        context,
        message: AppStrings.bioError,
      );
    } catch (_) {
      ErrorToast.show(
        context,
        message: AppStrings.bioError,
      );
    }
  }
}
