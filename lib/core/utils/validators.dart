import 'package:q_hub_mobile/core/constants/app_strings.dart';

class Validators {
  static String? required(String? v) =>
      (v == null || v.trim().isEmpty) ? AppStrings.errRequired : null;

  static String? email(String? v) =>
      RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(v ?? '')
          ? null
          : AppStrings.errInvalidEmail;

  static String? mobile(String? v) => RegExp(r'^[0-9]{10}$').hasMatch(v ?? '')
      ? null
      : AppStrings.errInvalidMobile;

  static String? password(String? v) =>
      (v != null && v.length >= 6) ? null : AppStrings.errInvalidPassword;

  static String? confirmPassword(String? v, String pass) =>
      (v == pass) ? null : AppStrings.errPasswordMismatch;
}
