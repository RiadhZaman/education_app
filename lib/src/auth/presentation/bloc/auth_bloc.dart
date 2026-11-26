import 'dart:async';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';
import 'package:education_app/src/auth/domain/usecases/forgot_password.dart';
import 'package:education_app/src/auth/domain/usecases/sign_in.dart';
import 'package:education_app/src/auth/domain/usecases/sign_up.dart';
import 'package:education_app/src/auth/domain/usecases/update_user.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc( {
    required SignIn signIn,
    required SignUp signUp,
    required ForgotPassword forgotPassword,
    required UpdateUser updateUser})
      : _signIn = signIn,
        _signUp = signUp,
        _forgotPassword = forgotPassword,
        _updateUser = updateUser,
        super( AuthInitial() ) {
    on<AuthEvent>( (event, emit) {
      emit( AuthLoading() );
    });
    
    on<SignInEvent>(_signInHandler);
    on<SignUpEvent>(_signUpHandler);
    on<ForgotPasswordEvent>(_forgotPasswordHandler);
    on<UpdateUserEvent>(_updateUserHandler);
  }

  final SignIn _signIn;
  final SignUp _signUp;
  final ForgotPassword _forgotPassword;
  final UpdateUser _updateUser;

  FutureOr<void> _signInHandler(SignInEvent event, Emitter<AuthState> emit) async {

    final result = await _signIn( SignInParameters(email: event.email, password: event.password) );

    result.fold(
        (failure) => emit( AuthError(message: failure.errorMessage)),
        (user) => emit( SignedIn(user: user) )
    );
  }

  FutureOr<void> _signUpHandler(SignUpEvent event, Emitter<AuthState> emit) async {

    final result = await _signUp( SignUpParameters(email:event.email, password: event.password, fullName: event.name) );

    result.fold(
      (failure) => emit( AuthError(message: failure.errorMessage)),
      (_) => emit( SignedUp() ),
    );
  }



  FutureOr<void> _forgotPasswordHandler(ForgotPasswordEvent event, Emitter<AuthState> emit) async {

    final result = await _forgotPassword( event.email );

    result.fold(
      (failure) => emit( AuthError(message: failure.errorMessage)),
      (_) => emit( ForgotPasswordSent() ),
    );
  }

  FutureOr<void> _updateUserHandler(UpdateUserEvent event, Emitter<AuthState> emit) async {

    final result = await _updateUser( UpdateUserParameters(action: event.action, userData: event.userData ) );

    result.fold(
        (failure) => emit( AuthError(message: failure.errorMessage)),
        (_) => emit( UserUpdated() ),
    );
  }
}