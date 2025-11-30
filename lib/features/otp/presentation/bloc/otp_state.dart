part of 'otp_bloc.dart';

class OtpState {
  final String otp;
  final bool isOtpComplete;
  final bool isVerifying;
  final bool isVerified; // <-- Added
  final int secondsLeft;
  final bool resendEnabled;

  const OtpState({
    this.otp = "",
    this.isOtpComplete = false,
    this.isVerifying = false,
    this.isVerified = false,
    this.secondsLeft = OtpBloc.initialSeconds,
    this.resendEnabled = false,
  });

  OtpState copyWith({
    String? otp,
    bool? isOtpComplete,
    bool? isVerifying,
    bool? isVerified, // <-- Added
    int? secondsLeft,
    bool? resendEnabled,
  }) {
    return OtpState(
      otp: otp ?? this.otp,
      isOtpComplete: isOtpComplete ?? this.isOtpComplete,
      isVerifying: isVerifying ?? this.isVerifying,
      isVerified: isVerified ?? this.isVerified,
      secondsLeft: secondsLeft ?? this.secondsLeft,
      resendEnabled: resendEnabled ?? this.resendEnabled,
    );
  }
}
