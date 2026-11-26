import 'package:dartz/dartz.dart';
import 'package:education_app/src/on_boarding/domain/repositories/on_boarding_repository.dart';
import 'package:education_app/src/on_boarding/domain/usecases/check_if_user_is_first_timer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'on_boarding_repository_mock.dart';

void main() {
  late OnBoardingRepository testRepo;
  late CheckIfUserIsFirstTimer testUsecase;

  setUp( () {
    testRepo = MockOnBoardingRepository();
    testUsecase = CheckIfUserIsFirstTimer(testRepo);
  });

  test(
      'Should get a response from the [MockOnBoardingRepository]',
      () async {

        //Arrange:
        when( () => testRepo.checkIfUserIsFirstTimer() ).thenAnswer(
                (_) async => const Right(true));

        //Act:
        final result = await testUsecase();

        //Assert:
        expect( result, equals(const Right<dynamic, bool>(true)));
        verify( () => testRepo.checkIfUserIsFirstTimer()).called(1);  //Here 'called' method's parameter determine how many times this called during test.
        verifyNoMoreInteractions(testRepo); //This method closing interaction with 'OnBoardingRepository' for this test.
      }
  );
}