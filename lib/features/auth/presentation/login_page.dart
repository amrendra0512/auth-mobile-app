// ignore_for_file: use_build_context_synchronously

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:q_hub_mobile/core/constants/color_constants.dart';
import 'package:q_hub_mobile/core/constants/app_strings.dart';
import 'package:q_hub_mobile/core/constants/app_styles.dart';

import 'package:q_hub_mobile/core/router/app_router.dart';
import 'package:q_hub_mobile/core/services/biometric_services.dart';
import 'package:q_hub_mobile/core/utils/validators.dart';

import 'package:q_hub_mobile/core/widgets/app_appbar.dart';
import 'package:q_hub_mobile/core/widgets/app_body.dart';
import 'package:q_hub_mobile/core/widgets/app_button.dart';
import 'package:q_hub_mobile/core/widgets/app_input_field.dart';
import 'package:q_hub_mobile/core/widgets/auth_header.dart';
import 'package:q_hub_mobile/core/widgets/error_toast.dart';
import 'package:q_hub_mobile/core/widgets/success_toast.dart';
import 'package:q_hub_mobile/core/widgets/shimmer_container.dart';

import 'package:q_hub_mobile/features/auth/presentation/auth_footer.dart';

import 'bloc/auth_bloc.dart';

@RoutePage()
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage>
    with SingleTickerProviderStateMixin {
  bool _isFormValid = false;
  bool _obscurePassword = true;

  late final TextEditingController emailCtrl;
  late final TextEditingController passwordCtrl;

  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    emailCtrl = TextEditingController();
    passwordCtrl = TextEditingController();

    emailCtrl.addListener(_validateForm);
    passwordCtrl.addListener(_validateForm);

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _shakeAnimation = Tween<double>(begin: 0, end: 18)
        .chain(CurveTween(curve: Curves.elasticIn))
        .animate(_shakeController);
  }

  void _validateForm() {
    final isValid = Validators.email(emailCtrl.text) == null &&
        Validators.password(passwordCtrl.text) == null;

    if (isValid != _isFormValid) {
      setState(() => _isFormValid = isValid);
    }
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  // ---------------------- LOGIN ----------------------
  void _performLogin(BuildContext context, bool isLoading) {
    if (!_isFormValid || isLoading) return;

    context.read<AuthBloc>().add(
          LoginRequested(
            emailCtrl.text.trim(),
            passwordCtrl.text.trim(),
          ),
        );
  }

  // ---------------------- GOOGLE SIGN-IN ----------------------
  Future<void> _googleLogin() async {
    final user = await GoogleSignIn().signIn();
    if (user == null) return;
    final auth = await user.authentication;
    if (auth.idToken != null) {
      context.read<AuthBloc>().add(GoogleLoginRequested(auth.idToken!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // ---------- ERROR ----------
        if (state.isFailure) {
          _shakeController.forward(from: 0);
          ErrorToast.show(
            context,
            message: state.failure!.message,
            code: state.failure!.code,
          );
        }
        // ---------- SUCCESS ----------
        if (state.isSuccess) {
          SuccessToast.show(context, AppStrings.bioSuccess);
          context.router.replace(const DashboardRoute());
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: const AppAppBar(title: AppStrings.login),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(
                child: ShimmerContainer(height: 80, width: 80),
              );
            }

            return AppBody(
              child: Center(
                child: AnimatedBuilder(
                  animation: _shakeController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(_shakeAnimation.value, 0),
                      child: child,
                    );
                  },
                  child: SizedBox(
                    width: 420,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // HEADER
                        const AuthHeader(
                          title: AppStrings.welcomeBack,
                          subtitle: AppStrings.loginSubtitle,
                        ),
                        // EMAIL
                        AppInputField(
                          label: AppStrings.email,
                          hint: AppStrings.emailHint,
                          controller: emailCtrl,
                          validator: Validators.email,
                          keyboardType: TextInputType.emailAddress,
                        ),

                        AppStyles.spaceMedium,

                        // PASSWORD
                        AppInputField(
                          label: AppStrings.password,
                          controller: passwordCtrl,
                          validator: Validators.password,
                          isPassword: true,
                          obscureText: _obscurePassword,
                          onToggleObscure: () {
                            setState(
                                () => _obscurePassword = !_obscurePassword);
                          },
                        ),
                        const SizedBox(height: 12),
                        // REMEMBER + FORGOT
                        Row(
                          children: [
                            const Checkbox(
                              value: true,
                              onChanged: null,
                              activeColor: AppColors.primaryBlue,
                            ),
                            const Text(AppStrings.rememberMe),
                            const Spacer(),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                AppStrings.forgotPassword,
                                style: TextStyle(color: AppColors.primaryBlue),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // LOGIN BUTTON
                        AppButton(
                          label: AppStrings.login,
                          enabled: _isFormValid && !state.isLoading,
                          isLoading: state.isLoading,
                          onPressed: () =>
                              _performLogin(context, state.isLoading),
                        ),

                        const SizedBox(height: 12),

                        // ---------------- BIOMETRIC LOGIN ----------------

                        AppButton(
                          label: AppStrings.biometricLogin,
                          enabled: !state.isLoading,
                          isLoading: state.isLoading,
                          textColor: AppColors.textPrimary,
                          gradientColors: const [
                            Colors.white,
                            Colors.white,
                          ],
                          onPressed: () {
                            BiometricService.I.authenticateUser(
                              context: context,
                              isLoading: state.isLoading,
                            );
                          },
                        ),
                        const SizedBox(height: 24),

                        // OTP LOGIN LINK
                        Align(
                          alignment: Alignment.center,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              AppStrings.biometricOtpLogin,
                              style: TextStyle(
                                color: AppColors.primaryBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // DIVIDER
                        const Row(
                          children: [
                            Expanded(
                                child: Divider(color: AppColors.dividerGrey)),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                AppStrings.orContinueWith,
                                style:
                                    TextStyle(color: AppColors.textSecondary),
                              ),
                            ),
                            Expanded(
                                child: Divider(color: AppColors.dividerGrey)),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // GOOGLE BUTTON
                        AppButton(
                          label: AppStrings.continueWithGoogle,
                          enabled: !state.isLoading,
                          isLoading: state.isLoading,
                          textColor: AppColors.textPrimary,
                          gradientColors: const [
                            Colors.white,
                            Colors.white,
                          ],
                          onPressed:
                              state.isLoading ? null : () => _googleLogin(),
                        ),

                        const SizedBox(height: 20),

                        const AuthFooter(isLoginPage: true),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
