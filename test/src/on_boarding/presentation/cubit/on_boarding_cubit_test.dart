import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/src/on_boarding/domain/usecases/cache_first_timer.dart';
import 'package:education_app/src/on_boarding/domain/usecases/check_if_user_is_first_timer.dart';
import 'package:education_app/src/on_boarding/presentation/cubit/on_boarding_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCacheFirstTimer extends Mock implements CacheFirstTimer {
}

class MockCheckIfUserIsFirstTimer extends Mock implements CheckIfUserIsFirstTimer {
}

void main() {
  late CacheFirstTimer testCacheFirstTimer;
  late CheckIfUserIsFirstTimer testCheckIfUserIsFirstTimer;
  late OnBoardingCubit testOnBoardingCubit;

  setUp( () {
    testCacheFirstTimer = MockCacheFirstTimer();
    testCheckIfUserIsFirstTimer = MockCheckIfUserIsFirstTimer();
    testOnBoardingCubit = OnBoardingCubit(
        cacheFirstTimer: testCacheFirstTimer,
        checkIfUserIsFirstTimer: testCheckIfUserIsFirstTimer);
  });

  final testFailure = CacheFailureRz(
      message: 'Insufficient Storage Permission',
      statusCode: 4032);

  test('Initial state should be [OnBoardingInitial]',
    () async {
      //Assert:
      expect(testOnBoardingCubit.state, const OnBoardingInitial());
    }
  );

  group('cacheFirstTimer',
    () {
      blocTest<OnBoardingCubit, OnBoardingState>(
        'Should emit [CachingFirstTime, UserCached] when successful.',
        build: () {
          when( () => testCacheFirstTimer()).thenAnswer((_) async => const Right(null));
          return testOnBoardingCubit;
        },

        act: (cub) => cub.cacheFirstTimer(),

        expect: () => const [
          CachingFirstTimer(),
          UserCached(),
        ],

        verify: (_) {
          verify( () => testCacheFirstTimer()).called(1);
          verifyNoMoreInteractions(testCacheFirstTimer);
        }
      );

      blocTest<OnBoardingCubit, OnBoardingState>(
        'Should emit [CachingFirstTimer, OnBoardingError] when unsuccessful.',
        build: () {
          when( () => testCacheFirstTimer()).thenAnswer(
            (_) async => Left<FailureRz, dynamic>(testFailure), );

          return testOnBoardingCubit;
        },

        act: (cub) => cub.cacheFirstTimer(),

        expect: () => [
          const CachingFirstTimer(),
          OnBoardingError(testFailure.errorMessage),
        ],

        verify: (_) {
          verify( () => testCacheFirstTimer()).called(1);
          verifyNoMoreInteractions(testCacheFirstTimer);
        }
      );
    },
  );

  group('checkIfUserIsFirstTimer',
    () {
      blocTest<OnBoardingCubit, OnBoardingState>(
        'Should emit [CheckingIfUserIsFirstTimer, OnBoardingStatus] when successful.',
        build: () {
          when( () => testCheckIfUserIsFirstTimer()).thenAnswer( (_) async =>
            const Right(false),
          );
          return testOnBoardingCubit;
        },

        act: (cub) => cub.checkIfUserIsFirstTimer(),

        expect: () => const [
          CheckingIfUserIsFirstTimer(),
          OnBoardingStatus(isFirstTimer: false),
        ],

        verify: (_) {
          verify( () => testCheckIfUserIsFirstTimer()).called(1);
          verifyNoMoreInteractions(testCheckIfUserIsFirstTimer);
        },
      );

      blocTest<OnBoardingCubit, OnBoardingState>(
        'Should emit [CheckingIfUserIsFirstTimer, OnBoardingStatus] when unsuccessful.',
        build: () {
          when( () => testCheckIfUserIsFirstTimer()).thenAnswer( (_) async =>
            Left(testFailure), );

          return testOnBoardingCubit;
        },

        act: (cub) => cub.checkIfUserIsFirstTimer(),

        expect: () => const [
          CheckingIfUserIsFirstTimer(),
          OnBoardingStatus(isFirstTimer: true),
        ],

        verify: (_) {
          verify( () => testCheckIfUserIsFirstTimer()).called(1);
          verifyNoMoreInteractions(testCheckIfUserIsFirstTimer);
        },
      );
    },
  );
}