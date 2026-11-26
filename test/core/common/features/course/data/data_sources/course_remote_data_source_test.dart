import 'package:education_app/core/common/features/course/data/data_sources/course_remote_data_source.dart';
import 'package:education_app/core/common/features/course/data/models/course_model.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:firebase_storage_mocks/firebase_storage_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in_mocks/google_sign_in_mocks.dart';

void main() {
  late CourseRemoteDataSource testRemoteDataSource;
  late MockFirebaseAuth testAuth;
  late FakeFirebaseFirestore testFirestore;
  late MockFirebaseStorage testStorage;

  setUp( () async {

    final testUser = MockUser(
      uid: 'uid',
      email: 'email',
      displayName: 'displayName',
    );

    final googleSignIn = MockGoogleSignIn();
    final signInAccount = await googleSignIn.signIn();
    final googleAuth = await signInAccount?.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    testAuth = MockFirebaseAuth( mockUser: testUser );
    await testAuth.signInWithCredential(credential);
    testFirestore = FakeFirebaseFirestore();
    testStorage = MockFirebaseStorage();
    testRemoteDataSource = CourseRemortDataSourceImplementation(
        auth: testAuth,
        firestore: testFirestore,
        storage: testStorage
    );
  });

  group('addCourse', () {
    test('Should add the given course to the firestore collection.', () async {
      //Arrange:
      final course = CourseModel.empty();

      //Act:
      await testRemoteDataSource.addCourse(course);

      //Assart:
      final firestoreData = await testFirestore.collection('courses').get();
      expect( firestoreData.docs.length, 1 );

      final courseRef = firestoreData.docs.first;
      expect( courseRef.data()['id'], courseRef.id ); // Because on firestore document id is same as course id.

      final groupData = await testFirestore.collection('groups').get();
      expect(groupData.docs.length,1);

      final groupRef = groupData.docs.first;
      expect( groupRef.data()['id'], groupRef.id );

      expect(courseRef.data()['groupId'], groupRef.id);
      expect(groupRef.data()['courseId'], courseRef.id);
    });
  });

  group('getCourses', () {
    
    test('Should return a List<Course> when the call is successful.', () async {

      //Arrange:
      final firstDate = DateTime.now();
      final secondDate = DateTime.now().add(const Duration(seconds: 20));
      final expectedCourse = [
        CourseModel.empty().copyWith(createdAt: firstDate),
        CourseModel.empty().copyWith(createdAt: secondDate, id: '1', title: 'Course-1'),
      ];

      //Here we first adding a dummy course.
      for(final course in expectedCourse) {
        // await testRemoteDataSource.addCourse(course);
        await testFirestore.collection('courses').add(course.toMap());
      }

      //Act:
      final result = await testRemoteDataSource.getCourses();

      //Assert:
      expect(result, expectedCourse);
    });
  });
}