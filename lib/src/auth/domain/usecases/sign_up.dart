import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';

class SignUp extends UsecaseWithParameters<void, SignUpParameters>{

  SignUp(this._repository);

  final AuthRepository _repository;
  @override
  ResultFutureRz<void> call(SignUpParameters parameter) => _repository.signUp(
      email: parameter.email,
      fullName: parameter.fullName,
      password: parameter.password,
  );

}

class SignUpParameters extends Equatable {

  const SignUpParameters({required this.email, required this.password, required this.fullName});


  const SignUpParameters.empty() : this(
    email: '',
    password: '',
    fullName: '',
  );

  final String email;
  final String password;
  final String fullName;
  
  @override
  List<Object?> get props => [email, password, fullName];

}