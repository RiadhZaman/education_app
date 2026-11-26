part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {

  const AuthEvent();
}

class SignInEvent extends AuthEvent {

  const SignInEvent( { required this.email, required this.password } );

  final String email;
  final String password;

  @override
  List<Object?> get props => [ email, password ];
}

class SignUpEvent extends AuthEvent {

  const SignUpEvent( { required this.name, required this.email, required this.password } );

  final String name;
  final String email;
  final String password;

  @override
  List<Object?> get props => [ name, email, password ];
}

class ForgotPasswordEvent extends AuthEvent {

  const ForgotPasswordEvent(this.email);

  final String email;

  @override
  List<Object?> get props => [email];
}

class UpdateUserEvent extends AuthEvent {

  UpdateUserEvent({ required this.action, required this.userData}) : assert(
  userData is String || userData is File,
  '[UserData] must be either a String or a File, but was ${userData.runtimeType}',
  );

  final UpdateUserAction action;
  final dynamic userData;
  @override
  List<Object?> get props => [ action, userData ];

}