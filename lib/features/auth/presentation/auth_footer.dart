import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:q_hub_mobile/core/constants/app_strings.dart';
import 'package:q_hub_mobile/core/constants/color_constants.dart';
import 'package:q_hub_mobile/core/router/app_router.dart';

class AuthFooter extends StatelessWidget {
  final bool isLoginPage;

  const AuthFooter({super.key, this.isLoginPage = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          isLoginPage ? AppStrings.noAccount : AppStrings.alreadyAccount,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        TextButton(
          onPressed: () {
            if (isLoginPage) {
              context.router.push(const SignupRoute());
            } else {
              context.router.pop();
            }
          },
          child: Text(
            isLoginPage ? AppStrings.createOne : AppStrings.login,
            style: const TextStyle(color: AppColors.primaryBlue),
          ),
        ),
      ],
    );
  }
}
