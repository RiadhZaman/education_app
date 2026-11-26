import 'package:dartz/dartz.dart';
import 'package:education_app/core/common/features/course/data/data_sources/course_remote_data_source.dart';
import 'package:education_app/core/common/features/course/data/models/course_model.dart';
import 'package:education_app/core/common/features/course/data/repositories/course_repository_implementation.dart';
import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCourseRemortDataSource extends Mock implements CourseRemoteDataSource {

}

void main() {
  late CourseRemoteDataSource testRemoteDataSource;
  late CourseRepositoryImplementation testRepoImpl;

  final tCourse = CourseModel.empty();

  setUp(() {
    testRemoteDataSource = MockCourseRemortDataSource();
    testRepoImpl = CourseRepositoryImplementation(remortDataSource: testRemoteDataSource);
    registerFallbackValue(tCourse);
  });

  //Fake Exception:
  const tException = ServerExceptionRz(
      message:'Something went wrong.',
      statusCode: '500',
  );

  group('addCourse', () {

    test('Should complete successfully when call to remote source is successful.', () async {

      when( () => testRemoteDataSource.addCourse( any() ) )
          .thenAnswer( (_) async => Future.value() );

      final result = await testRepoImpl.addCourse(tCourse);

      expect( result, const Right<dynamic, void>(null) );

      verify(() => testRemoteDataSource.addCourse(tCourse)).called(1);
      verifyNoMoreInteractions(testRemoteDataSource);
    });
    
    test('Should return [ServerFailureRz] when call to remote source is unsuccessful.', () async {

      when( () => testRemoteDataSource.addCourse( any() ) ).thenThrow(tException);

      final result = await testRepoImpl.addCourse(tCourse);

      expect(result, Left<FailureRz, void>(ServerFailureRz.fromException(tException)));

      verify(()=> testRemoteDataSource.addCourse(tCourse)).called(1);
      verifyNoMoreInteractions(testRemoteDataSource);
    });
    
  });

  group('getCourses', () {
    
    test('Should return [List<Course>] when call to remove source is successful', () async {

      when( () => testRemoteDataSource.getCourses() ).thenAnswer( (_) async => [tCourse] );

      final result = await testRepoImpl.getCourses();
      
      expect( result, isA<Right<dynamic, List<Course>>>() );
      
      verify(() => testRemoteDataSource.getCourses()).called(1);
      verifyNoMoreInteractions(testRemoteDataSource);
    });
    
    test('Should return [ServerFailureRz] when call to remote source is unsuccessful',
      () async {
        when( () => testRemoteDataSource.getCourses() ).thenThrow(tException);

        final result = await testRepoImpl.getCourses();

        expect(result, Left<FailureRz, dynamic>(ServerFailureRz.fromException(tException)));

        verify(() => testRemoteDataSource.getCourses()).called(1);
        verifyNoMoreInteractions(testRemoteDataSource);
      }
    );
  });
}