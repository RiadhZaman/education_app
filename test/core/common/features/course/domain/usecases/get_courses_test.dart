import 'package:dartz/dartz.dart';
import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/common/features/course/domain/repositories/course_repository.dart';
import 'package:education_app/core/common/features/course/domain/usecases/get_courses.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'course_repository_mock.dart';

void main() {
  late CourseRepository testRepository;
  late GetCourses testUsecase;
  
  setUp( () {
    testRepository = MockCourseRepository();
    testUsecase = GetCourses(repository: testRepository);
  } );

  test('Should get Courses from the repository', () async {
    //Arrange:
    when( () => testRepository.getCourses() ).thenAnswer( (_) async => const Right( [] ) );

    //Act:
    final result = await testUsecase();

    //Assert:
    expect( result, const Right<dynamic, List<Course>>( [] ));
    verify( () => testRepository.getCourses() ).called(1);
    verifyNoMoreInteractions(testRepository);
  });
}