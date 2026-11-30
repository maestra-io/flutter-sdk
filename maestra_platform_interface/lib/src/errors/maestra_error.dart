/// Maestra SDK error.
abstract class MaestraError implements Exception {
  /// Constructs a MaestraError.
  MaestraError({
    required this.message,
    required this.data,
  });

  /// Contains error message.
  final String message;

  /// Contains error data.
  final String data;

  @override
  String toString() {
    return '$message\n$data';
  }
}

/// Initialization error.
class MaestraInitializeError extends MaestraError {
  /// Constructs a MaestraInitializeError.
  MaestraInitializeError({
    required String message,
    required String data,
  }) : super(message: message, data: data);
}

/// Client error.
class MaestraValidationError extends MaestraError {
  /// Constructs a MaestraValidationError.
  MaestraValidationError({
    required String message,
    required String data,
    required this.code,
  }) : super(message: message, data: data);

  /// Contains error code.
  final String code;
}

/// Request error/server error.
class MaestraProtocolError extends MaestraError {
  /// Constructs a MaestraProtocolError.
  MaestraProtocolError({
    required String message,
    required String data,
    required this.code,
  }) : super(message: message, data: data);

  /// Contains error code.
  final String code;
}

/// Error for code 5xx.
class MaestraServerError extends MaestraError {
  /// Constructs a MaestraServerError.
  MaestraServerError({
    required String message,
    required String data,
    required this.code,
  }) : super(message: message, data: data);

  /// Contains error code.
  final String code;
}

/// Network error.
class MaestraNetworkError extends MaestraError {
  /// Constructs a MaestraNetworkError.
  MaestraNetworkError({
    required String message,
    required String data,
  }) : super(message: message, data: data);
}

/// Internal error.
class MaestraInternalError extends MaestraError {
  /// Constructs a MaestraInternalError.
  MaestraInternalError({
    required String message,
    required String data,
  }) : super(message: message, data: data);
}

/// Unknown error.
class MaestraUnknownError extends MaestraError {
  /// Constructs a MaestraUnknownError.
  MaestraUnknownError({
    required String message,
    required String data,
  }) : super(message: message, data: data);
}