import 'package:dartz/dartz.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/on_boarding/data/data_sources/on_boarding_local_data_source.dart';
import 'package:education_app/src/on_boarding/domain/repositories/on_boarding_repository.dart';

class OnBoardingRepositoryImplementation implements OnBoardingRepository {

  OnBoardingRepositoryImplementation(this._localDataSource);

  final OnBoardingLocalDataSource _localDataSource;

  @override
  ResultFutureRz<void> cacheFirstTimer() async {
    try {
      await _localDataSource.cacheFirstTimer();
      return const Right(null);
    } on CacheExceptionRz catch (error) {
      return Left(CacheFailureRz(message: error.message, statusCode: error.statusCode));
    }
  }

  @override
  ResultFutureRz<bool> checkIfUserIsFirstTimer() async {
    try {
      final result = await _localDataSource.checkIfUserIsFirstTimer();
      return Right(result);
    } on CacheExceptionRz catch (error) {
      return Left(CacheFailureRz(message: error.message, statusCode: error.statusCode));
    }
  }

}