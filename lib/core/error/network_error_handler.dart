import 'package:dio/dio.dart';
import 'package:medi_note/core/error/failures.dart';

class NetworkErrorHandler extends Interceptor {
  static Failure handleError(DioException error) {
    // Nếu lỗi đã được attach Failure => tránh wrap lại
    if (error.error is Failure) {
      return error.error as Failure;
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return NetworkFailure('No internet connection');

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response?.statusCode);

      case DioExceptionType.cancel:
        return NetworkFailure('Request cancelled');

      default:
        return NetworkFailure('Unknown network error');
    }
  }

  static Failure _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return ValidationFailure('Bad request');
      case 401:
        return AuthFailure('Unauthorized');
      case 403:
        return AuthFailure('Forbidden');
      case 404:
        return ServerFailure('Not found');
      case 500:
      case 502:
      case 503:
        return ServerFailure('Server unavailable');
      default:
        return ServerFailure('Unexpected server error');
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final failure = handleError(err);
    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        type: err.type,
        error: failure, // Attach Failure để repo có thể catch dạng Failure
        response: err.response,
      ),
    );
  }
}
