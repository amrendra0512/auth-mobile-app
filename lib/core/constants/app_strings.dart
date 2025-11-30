class AppStrings {
  // ---------------- AUTH MAIN TITLES ----------------
  static const String welcomeBack = "Welcome back";
  static const String loginSubtitle =
      "Log in to your analytics workspace to manage\nshipments, vehicles and conversations.";

  // ---------------- AUTH LABELS ---------------------
  static const String login = "Log In";
  static const String signup = "Sign Up";
  static const String email = "Email Address";
  static const String password = "Password";
  static const String emailHint = "you@example.com";

  static const fullName = "Full Name";
  static const fullNameHint = "Your full name";

  static const mobile = "Mobile Number";
  static const mobileHint = "9876543210";

  static const confirmPassword = "Confirm Password";

  static const alreadyAccount = "Already have an account?";

  // ---------------- AUTH ACTIONS --------------------
  static const String rememberMe = "Remember me";
  static const String forgotPassword = "Forgot password?";
  static const String googleSignIn = "Continue with Google";
  static const String orContinueWith = "or continue with";

  // ---------------- FOOTER --------------------------
  static const String noAccount = "Don't have an account?";
  static const String createOne = "Create one";

  // ---------------- GENERAL -------------------------
  static const String authTitle = "User Authentication";
  static const String loading = "Please wait...";
  static const String createAccount = "Create New Account";
  static const String accountCreated = "Welcome! Account created successfully!";

  // ----------- VALIDATION MESSAGES -----------
  static const errRequired = "This field is required";
  static const errInvalidEmail = "Enter a valid email address";
  static const errInvalidMobile = "Enter a valid 10-digit mobile number";
  static const errInvalidPassword = "Enter a valid password";
  static const errPasswordShort = "Password must be at least 6 characters";
  static const errPasswordMismatch = "Passwords do not match";

  // ----------- OTP --------------------------
  static const otpTitle = "Verify OTP";
  static const otpSubtitle =
      "Enter the 6-digit verification code sent to your registered mobile number.";
  static const otpLabel = "One-Time Password";
  static const otpHint = "Enter 6-digit code";
  static const otpNotReceived = "Didn’t receive the code?";
  static const resendCode = "Resend code";
  static const verifying = "Verifying...";
  static const verify = "Verify";
  static const otpResendIn = "Resend available in";
  static const otpInvalid = "Invalid OTP. Please try again.";

  // ----------- ENCRYPTION ERROR MESSAGES ----------
  static const encKeyMissing =
      "Encryption key missing. Please configure FIELD_ENC_KEY in SecureEnv.";

  static const encKeyInvalid =
      "Invalid encryption key. FIELD_ENC_KEY must be 32 bytes after decoding.";

  static const encInvalidPayload =
      "Invalid encrypted data format. Please try again.";

  // -------- BIOMETRIC MESSAGES --------
  static const bioNotSupported =
      "Biometric authentication is not supported on this device.";
  static const bioReason = "Login using Fingerprint or Face ID";
  static const bioFailed = "Biometric authentication failed.";
  static const bioSuccess = "Biometric login successful!";
  static const bioError = "Unable to authenticate using biometrics.";

  // -------- BIOMETRIC --------
  static const biometricLogin = "Login with Fingerprint / Face ID";
  static const biometricOtpLogin = "Login with OTP";

// Biometric errors/success
// static const bioNotSupported =
//     "Biometric authentication is not supported on this device.";
// static const bioReason = "Authenticate using Biometrics";
// static const bioFailed = "Biometric authentication failed.";
// static const bioSuccess = "Biometric login successful!";
// static const bioError =
//     "Unable to authenticate using biometrics. Please try again.";

// Google Login
  static const continueWithGoogle = "Continue with Google";
}

class TextConstants {
  TextConstants._();

  static const String appTitle = "My City";
  static const String welcome = "Welcome";
  static const String welcomeToCity = "Welcome to My City";
  static const String safetySecurity = "Safety & Security";
  static const String noDataFound = "No Data Found";
  static const String retry = "Retry";
  static const String somethingWentWrong =
      "Something went wrong. Please try again.";
  static const String login = "Log In";
  static const String logout = "Log Out";
  static const String email = "Email Address";
  static const String password = "Password";
  static const String otp = "OTP Verification";
  static const String dashboardTitle = "Dashboard";
}
