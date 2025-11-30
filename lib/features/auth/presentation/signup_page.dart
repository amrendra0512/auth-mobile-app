// ignore_for_file: use_build_context_synchronously

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:q_hub_mobile/core/constants/color_constants.dart';
import 'package:q_hub_mobile/core/encryption/aes_service.dart';
import 'package:q_hub_mobile/core/router/app_router.dart';
import 'package:q_hub_mobile/core/widgets/app_appbar.dart';
import 'package:q_hub_mobile/core/widgets/app_body.dart';
import 'package:q_hub_mobile/core/widgets/app_button.dart';
import 'package:q_hub_mobile/core/widgets/app_input_field.dart';
import 'package:q_hub_mobile/core/widgets/auth_header.dart';
import 'package:q_hub_mobile/core/widgets/error_toast.dart';
import 'package:q_hub_mobile/core/widgets/success_toast.dart';
import 'package:q_hub_mobile/features/auth/presentation/auth_footer.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_styles.dart';
import '../../../../core/utils/validators.dart';
import 'bloc/auth_bloc.dart';

@RoutePage()
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isFormValid = false;

  late final TextEditingController nameCtrl;
  late final TextEditingController emailCtrl;
  late final TextEditingController mobileCtrl;
  late final TextEditingController passwordCtrl;
  late final TextEditingController confirmCtrl;

  final focusName = FocusNode();
  final focusEmail = FocusNode();
  final focusMobile = FocusNode();
  final focusPassword = FocusNode();
  final focusConfirm = FocusNode();

  @override
  void initState() {
    super.initState();

    nameCtrl = TextEditingController();
    emailCtrl = TextEditingController();
    mobileCtrl = TextEditingController();
    passwordCtrl = TextEditingController();
    confirmCtrl = TextEditingController();

    nameCtrl.addListener(_updateButtonState);
    emailCtrl.addListener(_updateButtonState);
    mobileCtrl.addListener(_updateButtonState);
    passwordCtrl.addListener(_updateButtonState);
    confirmCtrl.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    final isValid = Validators.required(nameCtrl.text) == null &&
        Validators.email(emailCtrl.text) == null &&
        Validators.mobile(mobileCtrl.text) == null &&
        Validators.password(passwordCtrl.text) == null &&
        Validators.confirmPassword(confirmCtrl.text, passwordCtrl.text) == null;

    if (isValid != _isFormValid) {
      setState(() => _isFormValid = isValid);
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    mobileCtrl.dispose();
    passwordCtrl.dispose();
    confirmCtrl.dispose();

    focusName.dispose();
    focusEmail.dispose();
    focusMobile.dispose();
    focusPassword.dispose();
    focusConfirm.dispose();

    super.dispose();
  }

  // ------------------------------------------------------
  // CLEAN SIGNUP HANDLER
  // ------------------------------------------------------
  Future<void> _onSignupPressed(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    final encryptedEmail = await AesGcmService.I.encrypt(emailCtrl.text.trim());
    final encryptedMobile =
        await AesGcmService.I.encrypt(mobileCtrl.text.trim());
    final encryptedPassword =
        await AesGcmService.I.encrypt(passwordCtrl.text.trim());
    final name = nameCtrl.text.trim();

    context.read<AuthBloc>().add(
          SignupRequested(
            name: name,
            email: encryptedEmail,
            mobile: encryptedMobile,
            password: encryptedPassword,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.isFailure && state.failure != null) {
          ErrorToast.show(
            context,
            message: state.failure!.message,
            code: state.failure!.code,
          );
          return;
        }
        if (state.isSuccess) {
          SuccessToast.show(context, AppStrings.accountCreated);
          // Optional Navigation:
          context.router.replace(const DashboardRoute());
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.background,
        appBar: const AppAppBar(title: AppStrings.createAccount),
        body: AppBody(
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeader(
                  title: AppStrings.createAccount,
                  subtitle: AppStrings.createAccount,
                ),

                // ---------------- INPUT FIELDS ----------------
                AppInputField(
                  label: AppStrings.fullName,
                  hint: AppStrings.fullNameHint,
                  controller: nameCtrl,
                  validator: Validators.required,
                  focusNode: focusName,
                  nextFocus: focusEmail,
                ),
                AppStyles.spaceMedium,

                AppInputField(
                  label: AppStrings.email,
                  hint: AppStrings.emailHint,
                  controller: emailCtrl,
                  validator: Validators.email,
                  keyboardType: TextInputType.emailAddress,
                  focusNode: focusEmail,
                  nextFocus: focusMobile,
                ),
                AppStyles.spaceMedium,

                AppInputField(
                  label: AppStrings.mobile,
                  hint: AppStrings.mobileHint,
                  controller: mobileCtrl,
                  validator: Validators.mobile,
                  isMobile: true,
                  keyboardType: TextInputType.phone,
                  focusNode: focusMobile,
                  nextFocus: focusPassword,
                ),
                AppStyles.spaceMedium,

                AppInputField(
                  label: AppStrings.password,
                  controller: passwordCtrl,
                  validator: Validators.password,
                  isPassword: true,
                  focusNode: focusPassword,
                  nextFocus: focusConfirm,
                ),
                AppStyles.spaceMedium,

                AppInputField(
                  label: AppStrings.confirmPassword,
                  controller: confirmCtrl,
                  isPassword: true,
                  validator: (v) =>
                      Validators.confirmPassword(v, passwordCtrl.text),
                  focusNode: focusConfirm,
                ),
                AppStyles.spaceLarge,

                // ---------------- SIGNUP BUTTON ----------------
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    final isLoading = state.isLoading;

                    return AppButton(
                      label: AppStrings.signup,
                      enabled: _isFormValid && !isLoading,
                      isLoading: isLoading,
                      onPressed:
                          isLoading ? null : () => _onSignupPressed(context),
                    );
                  },
                ),

                const SizedBox(height: 24),
                const AuthFooter(isLoginPage: false),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
