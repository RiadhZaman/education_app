// import 'package:education_app/core/enums/update_user_action.dart';
// import 'package:education_app/src/auth/data/data_sources/auth_remote_data_source.dart';
// import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
// import 'package:firebase_storage_mocks/firebase_storage_mocks.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:google_sign_in_mocks/google_sign_in_mocks.dart';
//
// Future<void> main() async {
//   late FakeFirebaseFirestore cloudStoreClient;
//   late MockFirebaseAuth authClient;
//   late MockFirebaseStorage dbClient;
//   late AuthRemoteDataSource dataSource;
//   late MockGoogleSignIn googleSignIn;
//
//   setUp( () async {
//
//     cloudStoreClient = FakeFirebaseFirestore();
//     // Mock sign in with Google.
//     final googleSignIn = MockGoogleSignIn();
//     final signInAccount = await googleSignIn.signIn();
//     final googleAuth = await signInAccount!.authentication;
//     final AuthCredential credential = GoogleAuthProvider.credential(
//       accessToken: googleAuth.accessToken,
//       idToken: googleAuth.idToken,
//     );
//     // Sign in.
//     final mockUser = MockUser(
//       isAnonymous: false,
//       uid: 'some-uid',
//       email: 'bob@somedomain.com',
//       displayName: 'Bob',
//     );
//     authClient = MockFirebaseAuth(mockUser: mockUser);
//     final result = await authClient.signInWithCredential(credential);
//     final user = result.user;
//     print(mockUser.displayName);
//     dbClient = MockFirebaseStorage();
//
//     dataSource = AuthRemoteDataSourceImplementation(
//         authClient: authClient,
//         cloudStoreClient: cloudStoreClient,
//         dbClient: dbClient);
//   });
//
//   const tPassword = 'Test Password';
//   const tFullName = 'Test Full Name';
//   const tEmail = 'testemail@mail.org';
//
//   test('signUp', () async {
//     await dataSource.signUp(email: tEmail, fullName: tFullName, password: tPassword);
//
//     /*
//     Expect that the user was created in the firestore DB and the authClient
//     also has this user.
//      */
//     expect(authClient.currentUser, isNotNull);
//     expect( authClient.currentUser?.displayName, tFullName );
//
//     final user = await cloudStoreClient.collection('users').doc(authClient.currentUser?.uid).get();
//
//     expect(user.exists, isTrue);
//   });
//
//   test('signIn', () async {
//     await dataSource.signUp(email: 'newemail@mail.com', fullName: tFullName, password: tPassword);
//     await authClient.signOut();
//     await dataSource.signIn(email: 'newemail@mail.com', password: tPassword);
//
//     expect( authClient.currentUser, isNotNull );
//     expect(authClient.currentUser?.email, equals('newemail@mail.com'));
//   });
//
//   group('Update user name', () {
//     test('displayName', () async {
//       //Arrange:
//       await dataSource.signUp(email: tEmail, fullName: tFullName, password: tPassword);
//       // await dataSource.signIn(email: tEmail, password: tPassword);
//       await dataSource.updateUser(action: UpdateUserAction.displayName, userData: 'New R Name');
//
//       expect(authClient.currentUser!.displayName, 'New R Name');
//     });
//
//     test('Update user email', () async {
//       await dataSource.updateUser(action: UpdateUserAction.email, userData: 'notun@mail.com');
//
//       expect(authClient.currentUser!.email, 'notun@mail.com');
//     });
//   });
// }


//We use new packages for this testing because these codes are not working.
/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/src/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseStorage extends Mock implements FirebaseStorage {}

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}

class MockUser extends Mock implements User {
  final String _uid = 'test uid';

  @override
  String get uid => _uid;
}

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
  late FirebaseStorage testDbClint;
  late AuthRemoteDataSource testDataSource;
  late UserCredential testUserCredential;
  
  setUp( () {
    testAuthClint = MockFirebaseAuth();
    testCloudStoreClint = MockFirebaseFirestore();
    testDbClint = MockFirebaseStorage();
    final mockUser = MockUser();
    testUserCredential = MockUserCredential( mockUser );
    testDataSource = AuthRemoteDataSourceImplementation(
        authClient: testAuthClint,
        cloudStoreClient: testCloudStoreClint,
        dbClient: testDbClint);
  });

  group('signIn', () {

    test('Should complete successfully when call to the server is successful.', () async {

      when( () => testAuthClint.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'))).thenAnswer( (_) async => testUserCredential);

      when( () => testAuthClint.createUserWithEmailAndPassword(email: 'email', password: 'password') )
          .thenAnswer( (_) async => testUserCredential );

      when( () => testAuthClint.currentUser!.updateDisplayName(any()) )
          .thenAnswer( (_) async => Future.value() );

      when( () => testCloudStoreClint.collection(any()).doc().get() )
          .thenAnswer( (_) async => );

      //Create an user for Testing:
      await testDataSource.signUp(email: 'email', fullName: 'fullName', password: 'password');

      //Act:
      final result = await testDataSource.signIn(email: 'email', password: 'password');
      
      expect( result.email, equals( 'email' ) );
    });
  });
}

 */