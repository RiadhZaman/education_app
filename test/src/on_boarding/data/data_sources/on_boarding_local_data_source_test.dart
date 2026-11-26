import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/utils/consts.dart';
import 'package:education_app/src/on_boarding/data/data_sources/on_boarding_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late SharedPreferences testSharedPref;
  late OnBoardingLocalDataSource testLocalDataSource;

  setUp( () {
    testSharedPref = MockSharedPreferences();
    testLocalDataSource = OnBoardingLocalDataSourceImplementation(testSharedPref);
  });

  group(
    'cachedFirstTimer',
    () {
      test(
        'Should called [SharedPreferences] to cached the data.',
        () async {
          //Arrange:
          when( () => testSharedPref.setBool(any(), any())).thenAnswer((_) async => true);

          //Act:
          await testLocalDataSource.cacheFirstTimer();

          //Assert:
          verify(() => testSharedPref.setBool(kFirstTimerKey, false));
          verifyNoMoreInteractions(testSharedPref);

          // //Act:
          // //Check if it actually saved:
          // final result = testSharedPref.get(kFirstTimerKey);
          //
          // //Assert:
          // expect(result, false);
        },
      );

      test(
        'Should throw a [CacheExceptionRz] when there is an Error caching the data.',
            () async {
          //Arrange:
          when( () => testSharedPref.setBool(any(), any())).thenThrow(Exception()); //Throwing generic exception not our created exception.

          //Act:
          final methodCall = testLocalDataSource.cacheFirstTimer;

          //Assert:
          expect(methodCall, throwsA(isA<CacheExceptionRz>()));
          verify( () => testSharedPref.setBool(kFirstTimerKey, false)).called(1);
          verifyNoMoreInteractions(testSharedPref);
        }
      );
    },
  );
  
  group(
    'checkIfUserIsFirstTimer',
    () {
      test('Should call [SharedPreferences] to check if user is first timer and '
          'return the right response from storage when data exists',
        () async {
          //Arrange:
          when(() => testSharedPref.getBool(any())).thenReturn(false);

          //Act:
          final result = await testLocalDataSource.checkIfUserIsFirstTimer();

          //Assert:
          expect(result, false);
          verify(() => testSharedPref.getBool(kFirstTimerKey)).called(1);
          verifyNoMoreInteractions(testSharedPref);
        }
      );
      
      test('Should return true if there is no data in storage.',
        () async {
          //Arrange:
          when( () => testSharedPref.getBool(any())).thenReturn(null);

          //Act:
          final result = await testLocalDataSource.checkIfUserIsFirstTimer();

          //Assert:
          expect(result, true);
          verify(() => testSharedPref.getBool(kFirstTimerKey)).called(1);
          verifyNoMoreInteractions(testSharedPref);
        }
      );
      
      test('Should throw a [CacheException] when there is an error for retrieving the data.',
        () async {
          //Arrange:
          when( () => testSharedPref.getBool(kFirstTimerKey)).thenThrow(Exception());

          //Act:
          final methodCall = testLocalDataSource.checkIfUserIsFirstTimer();

          //Assert:
          expect(methodCall, throwsA(isA<CacheExceptionRz>()));
          verify( () => testSharedPref.getBool(kFirstTimerKey) ).called(1);
          verifyNoMoreInteractions(testSharedPref);
        }
      );
    },
  );
}