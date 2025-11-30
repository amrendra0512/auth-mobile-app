import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_strings.dart';

part 'otp_event.dart';
part 'otp_state.dart';

class OtpBloc extends Bloc<OtpEvent, OtpState> {
  static const int otpLength = 6;
  static const int initialSeconds = 30;

  Timer? _timer;

  /// FIX: Remove wrong constructor parameter
  OtpBloc() : super(const OtpState()) {
    on<OtpStarted>(_onStarted);
    on<OtpChanged>(_onOtpChanged);
    on<OtpVerifyRequested>(_onVerifyOtp);
    on<OtpResendRequested>(_onResendOtp);
  }

  // ---------------------------- INIT ----------------------------
  Future<void> _onStarted(OtpStarted event, Emitter<OtpState> emit) async {
    _startTimer(emit);
  }

  // ---------------------------- OTP CHANGE ----------------------------
  Future<void> _onOtpChanged(OtpChanged event, Emitter<OtpState> emit) async {
    emit(
      state.copyWith(
        otp: event.value,
        isOtpComplete: event.value.length == otpLength,
      ),
    );
  }

  // ---------------------------- VERIFY ----------------------------
  Future<void> _onVerifyOtp(
      OtpVerifyRequested event, Emitter<OtpState> emit) async {
    if (!state.isOtpComplete) return;

    emit(state.copyWith(isVerifying: true));

    await Future.delayed(const Duration(seconds: 1)); // Simulated API call

    // Simulated success
    if (event.otp == "123456") {
      emit(
        state.copyWith(
          isVerifying: false,
          isVerified: true, // <-- FIXED
        ),
      );
    } else {
      emit(state.copyWith(isVerifying: false));
      throw Exception(AppStrings.otpInvalid);
    }
  }

  // ---------------------------- RESEND ----------------------------
  Future<void> _onResendOtp(
      OtpResendRequested event, Emitter<OtpState> emit) async {
    emit(
      state.copyWith(
        resendEnabled: false,
        secondsLeft: initialSeconds,
      ),
    );

    _startTimer(emit);
  }

  // ---------------------------- TIMER ----------------------------
  void _startTimer(Emitter<OtpState> emit) {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondsLeft > 0) {
        emit(state.copyWith(secondsLeft: state.secondsLeft - 1));
      } else {
        emit(state.copyWith(resendEnabled: true));
        timer.cancel();
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
