import 'package:dartz/dartz.dart';
import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';
import 'package:education_app/src/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImplementation extends AuthRepository {
  AuthRepositoryImplementation(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;
  
  @override
  ResultFutureRz<void> forgotPassword(String email) async {
    try {
      await _remoteDataSource.forgotPassword(email);
      return const Right(null);
    } on ServerExceptionRz catch (error) {
      return Left(ServerFailureRz(message: error.message, statusCode: error.statusCode));
    }
  }

  @override
  ResultFutureRz<LocalUser> signIn({required String email, required String password}) async {
    try {
      final result = await _remoteDataSource.signIn(email: email, password: password);
      return Right(result);
    } on ServerExceptionRz catch (error) {
      return Left(ServerFailureRz(message: error.message, statusCode: error.statusCode));
    }
  }

  @override
  ResultFutureRz<void> signUp({required String email, required String fullName, required String password}) async {
    try {
      await _remoteDataSource.signUp(email: email, fullName: fullName, password: password);
      return const Right(null);
    } on ServerExceptionRz catch (error) {
      return Left(ServerFailureRz(message: error.message, statusCode: error.statusCode));
    }
  }

  @override
  ResultFutureRz<void> updateUser({required UpdateUserAction action, userData}) async {
    try {
      await _remoteDataSource.updateUser(action: action, userData: userData);
      return const Right(null);
    } on ServerExceptionRz catch (error) {
      return Left(ServerFailureRz(message: error.message, statusCode: error.statusCode));
    }
  }
}