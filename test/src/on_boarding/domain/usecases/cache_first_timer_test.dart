import 'package:dartz/dartz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/src/on_boarding/domain/repositories/on_boarding_repository.dart';
import 'package:education_app/src/on_boarding/domain/usecases/cache_first_timer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'on_boarding_repository_mock.dart';

void main() {
  late OnBoardingRepository testRepo;
  late CacheFirstTimer testUsecase;

  setUp( () {
    testRepo = MockOnBoardingRepository();
    testUsecase = CacheFirstTimer(testRepo);
  });

  test(
    'Should call the [OnBoardingRepository.cacheFirstTimer] and return [Right] data.',
    () async {
      //Arrange:
      when( () => testRepo.cacheFirstTimer() ).thenAnswer( (_) async => Left(
        ServerFailureRz(message: 'Unknown Error Occurred.', statusCode: 500),
      ));

      //Act:
      final result = await testUsecase();

      //Assert:
      expect( result, equals(
        Left<ServerFailureRz, dynamic>( ServerFailureRz(
            message: 'Unknown Error Occurred.', statusCode: 500),),),
      );

      verify( () => testRepo.cacheFirstTimer()).called(1);  //Here 'called' method's parameter determine how many times this called during test.
      verifyNoMoreInteractions(testRepo); //This method closing interaction with 'OnBoardingRepository' for this test.
    }
  );
}