import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:education_app/src/auth/domain/usecases/forgot_password.dart';
import 'package:education_app/src/auth/domain/usecases/sign_in.dart';
import 'package:education_app/src/auth/domain/usecases/sign_up.dart';
import 'package:education_app/src/auth/domain/usecases/update_user.dart';
import 'package:education_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSignIn extends Mock implements SignIn {

}

class MockSignUp extends Mock implements SignUp {

}

class MockForgotPassword extends Mock implements ForgotPassword {

}

class MockUpdateUser extends Mock implements UpdateUser {

}

void main() {
  late SignIn testSingIn;
  late SignUp testSignUp;
  late ForgotPassword testForgotPassword;
  late UpdateUser testUpdateUser;
  late AuthBloc testAuthBloc;

  // const tEmail = 'test@rmail.com';
  // const tPassword = 'Test Password';
  // const tFullName = 'Test Full Name';
  // const tUpdateUserAction = UpdateUserAction.values;

  const tSignUpParams = SignUpParameters.empty();
  const tSingInParams = SignInParameters.empty();
  const tUpdateUserParams = UpdateUserParameters.empty();
  
  setUp( () {
    testSingIn = MockSignIn();
    testSignUp = MockSignUp();
    testForgotPassword = MockForgotPassword();
    testUpdateUser = MockUpdateUser();
    testAuthBloc = AuthBloc(
        signIn: testSingIn,
        signUp: testSignUp,
        forgotPassword: testForgotPassword,
        updateUser: testUpdateUser);
  });

  setUpAll( () {
    registerFallbackValue(tSignUpParams);
    registerFallbackValue(tSingInParams);
    registerFallbackValue(tUpdateUserParams);
  });

  tearDown( () => testAuthBloc.close() );

  test('Initial State Should be [AuthInitial]', () {
    expect(testAuthBloc.state, AuthInitial());
  });

  final tServerFailure = ServerFailureRz(
      message: 'user-not-found',
      statusCode: 'There is no user record corresponding to this identifier. The suer may have been deleted.');

  group('SignIn', () {
    const tUser = LocalUserModel.empty();
    blocTest<AuthBloc, AuthState>(
      'Should loading [AuthLoading, SignedIn] when signIn succeed.',
      build: () {
        when( () => testSingIn(any())).thenAnswer( (_) async => const Right(tUser));
        return testAuthBloc;
      },

      act: (bloc) => bloc.add( SignInEvent(email: tSingInParams.email, password: tSingInParams.password), ),

      expect: () => {
        AuthLoading(),
        SignedIn(user: tUser)
      },

      verify: (_) {
        verify( () => testSingIn( tSingInParams ) ).called(1);
        verifyNoMoreInteractions(testSingIn);
      }
    );

    blocTest<AuthBloc, AuthState>(
        'Should emit [AuthLoading, AuthError] when signIn failed. ',
        build: () {
          when( () => testSingIn( any()) ).thenAnswer( (_) async => Left(tServerFailure));
          return testAuthBloc;
        },

        act: (bloc) => bloc.add( SignInEvent(email: tSingInParams.email, password: tSingInParams.password), ),

        expect: () => {
          AuthLoading(),
          AuthError(message: tServerFailure.errorMessage),
        },

        verify: (_) {
          verify( () => testSingIn( tSingInParams ) ).called(1);
          verifyNoMoreInteractions(testSingIn);
        }
    );
  });
}