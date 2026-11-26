import 'package:dartz/dartz.dart';
import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/common/features/course/domain/repositories/course_repository.dart';
import 'package:education_app/core/common/features/course/domain/usecases/add_course.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'course_repository_mock.dart';

void main() {
  late CourseRepository testRepository;
  late AddCourse testUsecase;

  final tCourse = Course.empty();

  setUp( () {
    testRepository = MockCourseRepository();
    testUsecase = AddCourse(repository: testRepository);
    registerFallbackValue(tCourse);
  });

  test('Should call [Course.addCourse]', () async {
    //Arrange:
    when( () => testRepository.addCourse( any() ))
        .thenAnswer( (_) async => const Right(null) );

    //Act:
    await testUsecase.call(tCourse);

    //Assert:
    verify( () => testRepository.addCourse(tCourse) ).called(1);
    verifyNoMoreInteractions(testRepository);
  });
}