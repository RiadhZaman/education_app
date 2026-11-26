import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';
import 'package:education_app/src/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';

class SignIn extends UsecaseWithParameters<LocalUser, SignInParameters>{

  SignIn(this._repository);

  final AuthRepository _repository;

  @override
  ResultFutureRz<LocalUser> call(SignInParameters parameter) {
    return _repository.signIn(
        email: parameter.email,
        password: parameter.password,
    );
  }
  
}

class SignInParameters extends Equatable {

  const SignInParameters({required this.email, required this.password});

  const SignInParameters.empty() : email = '', password = '';

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];

}