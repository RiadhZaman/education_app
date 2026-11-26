import 'package:dartz/dartz.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/src/on_boarding/data/data_sources/on_boarding_local_data_source.dart';
import 'package:education_app/src/on_boarding/data/repositories/on_boarding_repository_implementation.dart';
import 'package:education_app/src/on_boarding/domain/repositories/on_boarding_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockOnBoardingLocalDataSource extends Mock implements OnBoardingLocalDataSource {
}

void main() {
  late OnBoardingLocalDataSource testLocalDataSource;
  late OnBoardingRepositoryImplementation testRepoImplementation;

  setUp( () {
    testLocalDataSource = MockOnBoardingLocalDataSource();
    testRepoImplementation = OnBoardingRepositoryImplementation(testLocalDataSource);
  });

  test(
    'Should be a subclass of [OnBoardingRepository]',
    () {
      //Assert:
      expect(testRepoImplementation, isA<OnBoardingRepository>());
    }
  );

  group(
    'cacheFirstTimer',
    () {
      test(
        'Should complete successfully when call to local data source is successful.',
        () async {

          //Arrange:
          when(() => testLocalDataSource.cacheFirstTimer()).thenAnswer((_) async => Future.value()); //Because 'cacheFirstTimer' return void.

          //Act:
          final result = await testRepoImplementation.cacheFirstTimer();

          //Assert:
          expect(result, equals(const Right<dynamic, void>(null),),);
          verify( () => testLocalDataSource.cacheFirstTimer()).called(1);  //Here 'called' method's parameter determine how many times this called during test.
          verifyNoMoreInteractions(testLocalDataSource); //This method closing interaction with 'OnBoardingRepositoryImplementation' for this test.
        }
      );

      test(
        'Should return [CacheFailure] when call to local source is unsuccessful',
        () async {
          //Arrange:
          when( () => testLocalDataSource.cacheFirstTimer()).thenThrow(
            const CacheExceptionRz(message: 'Insufficient storage.'),
          );

          //Act:
          final result = await testRepoImplementation.cacheFirstTimer();

          //Assert:
          expect(result, Left<CacheFailureRz, dynamic>(
            CacheFailureRz(message: 'Insufficient storage.', statusCode: 500),
          ));
          verify( () => testLocalDataSource.cacheFirstTimer()).called(1);  //Here 'called' method's parameter determine how many times this called during test.
          verifyNoMoreInteractions(testLocalDataSource); //This method closing interaction with 'OnBoardingRepositoryImplementation' for this test.
        }
      );
    }
  );

  group(
    'checkIfUserIsFirstTimer',
    (){
      test(
        'Should return true when user is first timer.',
        () async {
          //Arrange:
          when( () => testLocalDataSource.checkIfUserIsFirstTimer()).thenAnswer(
              (_) async => Future.value(true),);

          //Act:
          final result = await testRepoImplementation.checkIfUserIsFirstTimer();

          //Assart:
          expect(result, equals(const Right<dynamic, bool>(true),),);
          verify( () => testLocalDataSource.checkIfUserIsFirstTimer()).called(1);
          verifyNoMoreInteractions(testLocalDataSource);
        }
      );

      test(
        'Should return false when user is not first timer.',
        () async {
          //Arrange:
          when(() => testLocalDataSource.checkIfUserIsFirstTimer()).thenAnswer(
            (_) async => Future.value(false), );
          
          //Act:
          final result = await testRepoImplementation.checkIfUserIsFirstTimer();
          
          //Assart:
          expect(result, equals(const Right<dynamic, bool>(false),),);
          verify( () => testLocalDataSource.checkIfUserIsFirstTimer()).called(1);
          verifyNoMoreInteractions(testLocalDataSource);
        }
      );

      test(
        'Should return a [CacheFailureRz] when call to local data source is unsuccessful',
        () async {
          //Arrange:
          when( () => testLocalDataSource.checkIfUserIsFirstTimer()).thenThrow(
            const CacheExceptionRz(
              message: 'Insufficient Permission',
              statusCode: 403,
            ),
          );

          //Act:
          final result = await testRepoImplementation.checkIfUserIsFirstTimer();

          //Assert:
          expect(result, equals( Left<CacheFailureRz, dynamic>(
            CacheFailureRz(message: 'Insufficient Permission', statusCode: 403),
          )));
          verify( () => testLocalDataSource.checkIfUserIsFirstTimer()).called(1);
          verifyNoMoreInteractions(testLocalDataSource);
        }
      );
  });
}