import 'package:dartz/dartz.dart';
import 'package:tornet/core/errors/failures.dart';

typedef Result<T> = Either<Failure, T>;
typedef FutureResult<T> = Future<Result<T>>;

