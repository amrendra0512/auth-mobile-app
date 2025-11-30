
class AppLogger {
  const AppLogger._();

  static void log(String message) {
    // ignore: avoid_print
    print("[LOG] $message");
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    // ignore: avoid_print
    print("[ERROR] $message");
    if (error != null) {
      print("Error: $error");
    }
    if (stackTrace != null) {
      print(stackTrace);
    }
  }
}
