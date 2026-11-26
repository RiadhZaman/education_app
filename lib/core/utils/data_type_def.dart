import 'package:dartz/dartz.dart';
import 'package:education_app/core/errors/failures_rz.dart';

typedef ResultFutureRz<T> = Future<Either<FailureRz, T>>;

typedef DataMapRz = Map<String, dynamic>;