abstract class AppException implements Exception {
  final String message;
  final int? code;
  final dynamic cause; // original error (optional)
  const AppException(this.message, {this.code, this.cause});

  @override
  String toString() => '$runtimeType: $message';
}

/// Network-related issues (no internet, timeout, etc.)
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code, super.cause});
}

/// Server responded with an error (HTTP 4xx or 5xx)
class ServerException extends AppException {
  const ServerException(super.message, {super.code, super.cause});
}

/// Local cache or database error
class CacheException extends AppException {
  const CacheException(super.message, {super.cause});
}

/// Authentication or authorization error
class AuthException extends AppException {
  const AuthException(super.message, {super.code, super.cause});
}

/// Unexpected, unclassified errors
class UnexpectedException extends AppException {
  const UnexpectedException(super.message, {super.cause});
}

/// Data validation error (invalid input, etc.)
class ValidationException extends AppException {
  const ValidationException(super.message, {super.cause});
}
