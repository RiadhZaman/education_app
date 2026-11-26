import 'dart:convert';

import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../fixtures/fixture_reader.dart';

void main() {
  const testLocalUserModel = LocalUserModel.empty();
  
  test('Should return be a subclass of [LocalUser] entity',
    () => expect( testLocalUserModel, isA<LocalUser>() ), );

  final testMap = jsonDecode( fixture('user_dummy.json') ) as DataMapRz;
  
  group('fromMap',
    () {
      test('Should return a valid [LocalUserModel] from the map',
        () {
          //Act:
          final result = LocalUserModel.fromMap(testMap);

          //Assart:
          expect(result, isA<LocalUserModel>());
          expect(result, equals(testLocalUserModel));
        }
      );
      
      test('Should throw an [Error] when the map is invalid.',
        () {
          //Act:
          final erroredMap = testMap..remove('uid');
          const testCall = LocalUserModel.fromMap;

          //Assart:
          expect( () => testCall(erroredMap), throwsA(isA<Error>()));
          //Or
          expect(() => testCall.call(erroredMap), throwsA(isA<Error>()));
        }
      );
    }
  );

  group('toMap',
    () {
      test('Should return a valid [DataMapRz] from the user model',
        () {
          //Act:
          final result = testLocalUserModel.toMap();

          //Assert:
          expect(result, equals(testMap));
        }
      );
    }
  );

  group('copyWith',
    () {
      test('Should return a valid [LocalUserModel] with updated values.',
        () {
          //Act:
          final result = testLocalUserModel.copyWith(uid: '242');

          //Assert:
          expect(result.uid, '242');
          //Or
          expect(result.uid, equals('242'));
        }
      );
    }
  );
}