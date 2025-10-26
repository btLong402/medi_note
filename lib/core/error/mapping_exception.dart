import 'package:medi_note/core/error/exceptions.dart';
import 'package:medi_note/core/error/failures.dart';

extension MappingException on Exception {
  Failure toFailure() {
    if (this is ServerException) {
      final exception = this as ServerException;
      return ServerFailure(exception.message);
    } else if (this is NetworkException) {
      final exception = this as NetworkException;
      return NetworkFailure(exception.message);
    } else if (this is CacheException) {
      final exception = this as CacheException;
      return CacheFailure(exception.message);
    } else if (this is AuthException) {
      final exception = this as AuthException;
      return AuthFailure(exception.message);
    } else if (this is ValidationException) {
      final exception = this as ValidationException;
      return ValidationFailure(exception.message);
    } else {
      final exception = this as UnexpectedException;
      return ServerFailure(exception.message);
    }
  }
}
