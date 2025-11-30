/// Centralized API endpoint constants used across the application.
/// This class ensures that all network routes remain consistent,
/// maintainable, and easy to modify from a single source.
///
/// Usage:
///   final url = ApiConstants.baseUrl + ApiConstants.login;
class ApiConstants {
  ApiConstants._(); // Prevents instantiation

  /// Base URL for all API requests.
  static const String baseUrl = "http://10.0.2.2:5000";

  // ---------------------------------------------------------------------------
  // AUTH ENDPOINTS
  // ---------------------------------------------------------------------------

  /// User login (email/password)
  static const String login = "/auth/v1/login";

  /// User login (email/password)
  static const String signup = "/auth/v1/signup";

  /// Refresh the access token
  static const String refreshToken = "/auth/v1/refresh-token";

  /// Verify OTP for login or signup
  static const String verifyOtp = "/auth/v1/otp/verify";

  /// Google OAuth sign-in
  static const String googleSignIn = "/auth/google";

  // ---------------------------------------------------------------------------
  // HOME / FO MODULE
  // ---------------------------------------------------------------------------

  /// Home page data for Front Office
  static const String homeFo = "/home-fo";

  // ---------------------------------------------------------------------------
  // DASHBOARD
  // ---------------------------------------------------------------------------

  /// Dashboard summary & widgets
  static const String dashboard = "/dashboard";
}

/// A simple utility helper to build complete API URLs safely.
///
/// Usage:
///   final url = ApiHelper.url(ApiConstants.login);
///
class ApiHelper {
  ApiHelper._(); // Prevent instantiation

  /// Returns the full API endpoint by combining base URL + path.
  static String url(String path) {
    return "${ApiConstants.baseUrl}$path";
  }
}
