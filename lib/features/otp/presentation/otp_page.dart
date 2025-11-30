// ignore_for_file: use_build_context_synchronously

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:q_hub_mobile/core/constants/color_constants.dart';
import 'package:q_hub_mobile/core/router/app_router.dart';
import 'package:q_hub_mobile/core/constants/app_strings.dart';
import 'package:q_hub_mobile/core/constants/app_styles.dart';

import '../../../../core/di/injection.dart';
import 'bloc/otp_bloc.dart';

@RoutePage()
class OtpPage extends StatelessWidget {
  const OtpPage({super.key, this.contact});

  final String? contact;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<OtpBloc>()..add(OtpStarted(contact ?? "")),
      child: _OtpView(contact: contact),
    );
  }
}

class _OtpView extends StatefulWidget {
  final String? contact;
  const _OtpView({this.contact});

  @override
  State<_OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<_OtpView> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focus;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      OtpBloc.otpLength,
      (_) => TextEditingController(),
    );

    _focus = List.generate(
      OtpBloc.otpLength,
      (_) => FocusNode(),
    );
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  void _handleOtpChange(int index, String value) {
    final otp = _controllers.map((e) => e.text).join();

    context.read<OtpBloc>().add(OtpChanged(otp));

    // Auto move to next field
    if (value.isNotEmpty && index < _focus.length - 1) {
      _focus[index + 1].requestFocus();
    }
    // Move back on empty
    else if (value.isEmpty && index > 0) {
      _focus[index - 1].requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.otpTitle),
        backgroundColor: AppColors.background,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: BlocListener<OtpBloc, OtpState>(
        listener: (context, state) async {
          if (state.isOtpComplete && !state.isVerifying && state.isVerified) {
            context.router.replace(const DashboardRoute());
          }
        },
        child: _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return BlocBuilder<OtpBloc, OtpState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                AppStrings.otpTitle,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "${AppStrings.otpSubtitle}\n${widget.contact ?? ""}",
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              _otpBoxes(state),
              const SizedBox(height: 24),
              _resendSection(state),
              AppStyles.spaceLarge,
              _verifyButton(state),
            ],
          ),
        );
      },
    );
  }

  Widget _otpBoxes(OtpState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(_controllers.length, (i) {
        return SizedBox(
          width: 48,
          child: TextField(
            controller: _controllers[i],
            focusNode: _focus[i],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            decoration: InputDecoration(
              counterText: "",
              filled: true,
              fillColor: AppColors.inputBackground,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.outlineGrey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.primaryBlue),
              ),
            ),
            onChanged: (v) => _handleOtpChange(i, v),
          ),
        );
      }),
    );
  }

  Widget _resendSection(OtpState state) {
    if (state.resendEnabled) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            AppStrings.otpNotReceived,
            style: TextStyle(color: AppColors.textSecondary),
          ),
          TextButton(
            onPressed: () {
              context
                  .read<OtpBloc>()
                  .add(OtpResendRequested(widget.contact ?? ""));
            },
            child: const Text(
              AppStrings.resendCode,
              style: TextStyle(color: AppColors.primaryBlue),
            ),
          ),
        ],
      );
    }

    return Center(
      child: Text(
        "${AppStrings.otpResendIn} 00:${state.secondsLeft.toString().padLeft(2, '0')}",
        style: const TextStyle(color: AppColors.textSecondary),
      ),
    );
  }

  Widget _verifyButton(OtpState state) {
    final enabled = state.isOtpComplete && !state.isVerifying;

    return SizedBox(
      width: double.infinity,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: enabled ? 1 : 0.5,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: AppColors.primaryBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: enabled
              ? () {
                  context.read<OtpBloc>().add(
                        OtpVerifyRequested(
                          state.otp,
                          widget.contact ?? "",
                        ),
                      );
                }
              : null,
          child: state.isVerifying
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(AppColors.white),
                  ),
                )
              : const Text(
                  AppStrings.verify,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                  ),
                ),
        ),
      ),
    );
  }
}
