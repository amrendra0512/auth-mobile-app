/// Centralized, reusable message constants for the entire application.
/// Use these messages in Bloc, Repository, and UI to avoid hard-coded strings.
class AppMessages {
  AppMessages._();

  // ---------------------------------------------------------------------------
  // SUCCESS MESSAGES
  // ---------------------------------------------------------------------------

  static const String loginSuccess = "Login successful";
  static const String signupSuccess = "Signup successful";
  static const String googleLoginSuccess = "Google login successful";

  // ---------------------------------------------------------------------------
  // ERROR MESSAGES
  // ---------------------------------------------------------------------------

  static const String invalidServerResponse =
      "Invalid response received from server";

  static const String loginFailed = "Login failed";
  static const String signupFailed = "Signup failed";
  static const String googleLoginFailed = "Google login failed";

  static const String networkError =
      "Network error. Please check your internet connection.";

  static const String unknownError = "Something went wrong. Please try again.";

  static const String dashboardLoadFailed =
      "Unable to load the dashboard at the moment. Please refresh or try again.";
}
