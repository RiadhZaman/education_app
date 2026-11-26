part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  AuthInitial();
}

class AuthLoading extends AuthState {
  AuthLoading();
}

class SignedUp extends AuthState {
  SignedUp();
}

class SignedIn extends AuthState {
  SignedIn({required this.user});

  final LocalUser user;

  @override
  List<Object?> get props => [user];
}

class ForgotPasswordSent extends AuthState {
  ForgotPasswordSent();
}

class UserUpdated extends AuthState {
  UserUpdated();
}

class AuthError extends AuthState {
  AuthError({required this.message});

  final String message;

  @override
  List<String> get props => [ message ];
}