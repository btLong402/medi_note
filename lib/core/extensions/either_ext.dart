import 'package:dartz/dartz.dart';
import 'package:medi_note/core/error/errors.dart';

extension EitherExt<L extends Failure, R> on Either<L, R> {
  /// Dễ dàng lấy Right hoặc null
  R? get rightOrNull => fold((_) => null, (r) => r);

  /// Dễ dàng lấy Left hoặc null
  L? get leftOrNull => fold((l) => l, (_) => null);

  /// Gọi callback khi thành công
  Either<L, R> onSuccess(void Function(R data) onRight) {
    fold((_) {}, onRight);
    return this;
  }

  /// Gọi callback khi thất bại
  Either<L, R> onError(void Function(L failure) onLeft) {
    fold(onLeft, (_) {});
    return this;
  }

  /// Gọi callback đồng thời (tương tự fold)
  T foldResult<T>({
    required T Function(L failure) onFailure,
    required T Function(R data) onSuccess,
  }) {
    return fold(onFailure, onSuccess);
  }
}
