part of 'otp_bloc.dart';

abstract class OtpEvent {
  const OtpEvent();
}

class OtpStarted extends OtpEvent {
  final String contact;
  const OtpStarted(this.contact);
}

class OtpChanged extends OtpEvent {
  final String value;
  const OtpChanged(this.value);
}

class OtpVerifyRequested extends OtpEvent {
  final String otp;
  final String contact;
  const OtpVerifyRequested(this.otp, this.contact);
}

class OtpResendRequested extends OtpEvent {
  final String contact;
  const OtpResendRequested(this.contact);
}
