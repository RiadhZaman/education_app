import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/utils/consts.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage_mocks/firebase_storage_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {

  //Approach:1
  // User? _user;
  //
  // @override
  // User? get currentUser => null;
  //
  // set currentUser(User? user) {
  //   if(_user != user) _user = user;
  // }
}

class MockUser extends Mock implements User {
  String _uid = 'test uid';

  @override
  String get uid => _uid;

  set uid(String value) {
    if(_uid != value) _uid = value;
  }
}

class MockAuthCredential extends Mock implements AuthCredential{}

class MockUserCredential extends Mock implements UserCredential {

  MockUserCredential( [User? user] ) : _user = user;

  User? _user;

  @override
  User? get user => _user;

  set user(User? value) {
    if( _user != value ) _user = value; //Make sure always get new value.
  }
}

void main() {
  late FirebaseAuth testAuthClint;
  late FirebaseFirestore testCloudStoreClint;
  late MockFirebaseStorage testDbClint;
  late AuthRemoteDataSource testDataSource;
  late UserCredential testUserCredential;
  late DocumentReference<DataMapRz> testDocumentReference;
  late MockUser mockUser;

  const testUser = LocalUserModel.empty();

  setUpAll( () async {
    //Approach:1
    // testAuthClint = MockFirebaseAuth().._user = mockUser;

    testAuthClint = MockFirebaseAuth();
    testCloudStoreClint = FakeFirebaseFirestore();
    testDocumentReference = testCloudStoreClint.collection('users').doc();
    await testDocumentReference.set(testUser.copyWith(uid: testDocumentReference.id).toMap());
    testDbClint = MockFirebaseStorage();
    mockUser = MockUser().._uid = testDocumentReference.id;
    testUserCredential = MockUserCredential(mockUser);
    testDataSource = AuthRemoteDataSourceImplementation(
        authClient: testAuthClint,
        cloudStoreClient: testCloudStoreClint,
        dbClient: testDbClint);

    when( () => testAuthClint.currentUser ).thenReturn(mockUser);
  });

  const tPassword = 'Test Password';
  const tFullName = 'Test Full Name';
  const tEmail = 'testemail@mail.org';

  final tFirebaseAuthException = FirebaseAuthException(
      code: 'user-not-found',
      message: 'There is no user record corresponding to this identifier.');

  group('Forgot Password', () {
    
    test('Should complete successfully when no [Exception] is thrown.', () async {
      when( () => testAuthClint.sendPasswordResetEmail(email: any(named: 'email'),),)
          .thenAnswer((_) async => Future.value());

      final call = testDataSource.forgotPassword(tEmail);
      
      expect( call, completes );
      verify(() => testAuthClint.sendPasswordResetEmail(email: tEmail)).called(1);
      verifyNoMoreInteractions(testAuthClint);
    });
    
    test('Should throw [ServerExceptionRz] when [FirebaseAuthException] is thrown.', () async {
      when( () => testAuthClint.sendPasswordResetEmail(email: any(named: 'email'),),)
          .thenThrow( tFirebaseAuthException );

      final call = testDataSource.forgotPassword;

      expect( () => call(tEmail), throwsA( isA<ServerExceptionRz>() ), );
      verify(() => testAuthClint.sendPasswordResetEmail(email: tEmail)).called(1);
      verifyNoMoreInteractions(testAuthClint);
    });
  });

  group('Sign In', () {
    
    test('Should return [LocalUserModel] when no [Exception] is return.', () async {
      when( () => testAuthClint.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),),).thenAnswer( (_) async=> testUserCredential );

      final result = await testDataSource.signIn(email: tEmail, password: tPassword);

      expect(result.uid, testUserCredential.user?.uid);
      expect(result.points, 0);
      verify(() => testAuthClint.signInWithEmailAndPassword(email: tEmail, password: tPassword)).called(1);
      verifyNoMoreInteractions(testAuthClint);
    });
    
    test('Should thrown [ServerExceptionRz] when user is null after sign in', () async {
      final emptyTestUserCredential = MockUserCredential();
      when( () => testAuthClint.signInWithEmailAndPassword(
        email: any(named: 'email'),
        password: any(named: 'password'),),).thenAnswer( (_) async=> emptyTestUserCredential );

      final call = testDataSource.signIn;

      expect(() => call(email: tEmail, password: tPassword), throwsA(isA<ServerExceptionRz>()));
      verify(() => testAuthClint.signInWithEmailAndPassword(email: tEmail, password: tPassword)).called(1);
      verifyNoMoreInteractions(testAuthClint);
    });
    
    test('Should return [ServerExceptionRz] when [FirebaseAuthException] is thrown.', () async {
      when( () => testAuthClint.signInWithEmailAndPassword(
        email: any(named: 'email'),
        password: any(named: 'password'),),).thenThrow(tFirebaseAuthException);

      final call = testDataSource.signIn;

      expect(() => call(email: tEmail, password: tPassword), throwsA(isA<ServerExceptionRz>()));
      verify(() => testAuthClint.signInWithEmailAndPassword(email: tEmail, password: tPassword)).called(1);
      verifyNoMoreInteractions(testAuthClint);
    });
  });

  group('Sign Up', () {

    test('Should complete successfully when no [Exception] is thrown.', () async {

      when( () => testAuthClint.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'))).thenAnswer( (_) async => testUserCredential );

      when( () => testUserCredential.user?.updateDisplayName( any() ) ).thenAnswer( (_) async => Future.value() );
      when( () => testUserCredential.user?.updatePhotoURL( any() ) ).thenAnswer( (_) async => Future.value() );

      final call = testDataSource.signUp(email: tEmail, fullName: tFullName, password: tPassword);

      expect( call, completes );  //This 'completes' from 'matcher' built in package.
      verify( () => testAuthClint.createUserWithEmailAndPassword(email: tEmail, password: tPassword)).called(1);

      //Here we waiting for our User until created, after creating user then next verify() will get the users data.
      await untilCalled( () => testUserCredential.user?.updateDisplayName( any() ) );
      await untilCalled( () => testUserCredential.user?.updatePhotoURL( any() ) );

      verify( () => testUserCredential.user!.updateDisplayName(tFullName) ).called(1);
      verify( () => testUserCredential.user!.updatePhotoURL(kDefaultAvatar) ).called(1);

      verifyNoMoreInteractions(testAuthClint);

    });

    test('Should throw [ServerExceptionRz] when [FirebaseAuthException] is thrown.', () async {

      when( () => testAuthClint.createUserWithEmailAndPassword(
          email: any(named: 'email'), 
          password: any(named: 'password'))).thenThrow(tFirebaseAuthException);

      final call = testDataSource.signUp;

      expect(() => call(email: tEmail, fullName: tFullName, password: tPassword), throwsA(isA<ServerExceptionRz>()));
      verify(() => testAuthClint.createUserWithEmailAndPassword(email: tEmail, password: tPassword)).called(1);
    });
  });

  group('Update User', () {

    setUp( () {
      registerFallbackValue(MockAuthCredential());
    }, );

    test('Should update user displayName successfully when no [Exception] thrown', () async {
      when(() => mockUser.updateDisplayName(any()))
          .thenAnswer( (_) async => Future.value() ); //When success then always retrun Future.value().

      await testDataSource.updateUser(action: UpdateUserAction.displayName, userData: tFullName);

      verify( () => mockUser.updateDisplayName(tFullName) ).called(1);

      verifyNever(() => mockUser.updatePhotoURL(any()));
      verifyNever(() => mockUser.verifyBeforeUpdateEmail(any()));
      verifyNever(() => mockUser.updatePassword(any()));

      final userData = await testCloudStoreClint.collection('users').doc(mockUser.uid).get();
      
      expect( userData.data()!['fullName'], tFullName );
    });

    test('Should update user email successfully when no [Exception] is thrown.', () async {
      when( () => mockUser.verifyBeforeUpdateEmail(any())).thenAnswer( (_) async => Future.value() );

      await testDataSource.updateUser(action: UpdateUserAction.email, userData: tEmail );

      verify(() => mockUser.verifyBeforeUpdateEmail(tEmail)).called(1);

      verifyNever(() => mockUser.updatePhotoURL(any()));
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.updatePassword(any()));

      final user = await testCloudStoreClint.collection('users').doc(mockUser.uid).get();

      expect( user.data()!['email'], tEmail);
    });
    
    test('Should update user bio successfully when no [Exception] is thrown.', () async {
      const newBio = 'New Bio';

      await testDataSource.updateUser( action: UpdateUserAction.bio, userData: newBio );

      final user = await testCloudStoreClint.collection('users').doc(testDocumentReference.id).get();

      expect(user.data()!['bio'], newBio);

      verifyNever(() => mockUser.updatePhotoURL(any()));
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.updatePassword(any()));
      verifyNever(() => mockUser.verifyBeforeUpdateEmail(any()));
      //Or:
      // verifyZeroInteractions(mockUser);
    });
    
    test('Should update user password successfully when no [Exception] is thrown.', () async {

      when(() => mockUser.updatePassword(any())).thenAnswer((_) async => Future.value());

      when(() => mockUser.reauthenticateWithCredential(any())).thenAnswer((_) async => testUserCredential );

      when(() => mockUser.email ).thenReturn(tEmail);

      await testDataSource.updateUser(action: UpdateUserAction.password, userData:jsonEncode({
        'oldPassword': 'old password',
        'newPassword': tPassword,
      }));

      verify( () => mockUser.updatePassword(tPassword));

      verifyNever(() => mockUser.updatePhotoURL(any()));
      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.verifyBeforeUpdateEmail(any()));

      final user = await testCloudStoreClint.collection('users').doc(testDocumentReference.id).get();

      expect(user.data()!['password'], null);

    });
    
    test('Should update user profile pic successfully when no [Exception] is thrown.', () async {
      final newProfilePic = File('assets/images/user_avatar.png');

      when( () => mockUser.updatePhotoURL(any())).thenAnswer( (_) async => Future.value() );
      
      await testDataSource.updateUser(action: UpdateUserAction.profilePic, userData: newProfilePic);

      verify( () => mockUser.updatePhotoURL(any())).called(1);

      verifyNever(() => mockUser.updateDisplayName(any()));
      verifyNever(() => mockUser.updatePassword(any()));
      verifyNever(() => mockUser.verifyBeforeUpdateEmail(any()));
      
      expect(testDbClint.storedSettableMetadataMap.isNotEmpty, isTrue);
    });
  });
}