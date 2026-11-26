import 'package:dartz/dartz.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';
import 'package:education_app/src/auth/domain/usecases/sign_in.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'auth_repository_mock.dart';

void main() {
  late MockAuthRepository testRepo;
  late SignIn testUsecase;

  const testEmail = 'Test email';
  const testPassword = 'Test password';
  const testUser = LocalUser.empty();

  setUp( () {
    testRepo = MockAuthRepository();
    testUsecase = SignIn(testRepo);
  });

  test('Should return [LocalUser] from the [AuthRepository]',
    () async {
      //Arrange:
      when( () => testRepo.signIn(email: testEmail, password: testPassword)).thenAnswer(
          (_) async => const Right(testUser) );

      //Act:
      final result = await testUsecase(
        const SignInParameters(email: testEmail, password: testPassword), );

      //Assart:
      expect(result, const Right<dynamic, LocalUser>(testUser));
      verify( () => testRepo.signIn(email: testEmail, password: testPassword)).called(1);
      verifyNoMoreInteractions(testRepo);
    }
  );
}