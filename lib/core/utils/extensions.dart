import 'package:dartz/dartz.dart';

import '../error/failures.dart';
import '../types/result_types.dart';

extension FutureEitherX<T> on Future<T> {
  FutureResult<T> toEither() async {
    try {
      return Right(await this);
    } catch (e) {
      return Left(Failure.fromException(e));
    }
  }
}
