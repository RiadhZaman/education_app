import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';

abstract class AuthRepository {

  const AuthRepository();

  ResultFutureRz<LocalUser> signIn({
    required String email,
    required String password
  });

  ResultFutureRz<void> signUp({
    required String email,
    required String fullName,
    required String password
  });

  ResultFutureRz<void> forgotPassword(String email);

  ResultFutureRz<void> updateUser({
    required UpdateUserAction action,
    dynamic userData,
});
}