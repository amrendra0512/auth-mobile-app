class ApiResult<T> {
  final T? data;
  final ApiError? error;

  bool get isSuccess => error == null;

  ApiResult.success(this.data) : error = null;
  ApiResult.failure(this.error) : data = null;
}

class ApiError {
  final String message;
  final int? code;
  final String? uid; // backend error UID (U012 etc.)

  ApiError({
    required this.message,
    this.code,
    this.uid,
  });
}
