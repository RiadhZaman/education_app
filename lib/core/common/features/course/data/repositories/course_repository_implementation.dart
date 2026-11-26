import 'package:dartz/dartz.dart';
import 'package:education_app/core/common/features/course/data/data_sources/course_remote_data_source.dart';
import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/common/features/course/domain/repositories/course_repository.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/errors/failures_rz.dart';
import 'package:education_app/core/utils/data_type_def.dart';

class CourseRepositoryImplementation implements CourseRepository{

  CourseRepositoryImplementation({required CourseRemoteDataSource remortDataSource})
      : _remortDataSource = remortDataSource;

  final CourseRemoteDataSource _remortDataSource;

  @override
  ResultFutureRz<void> addCourse(Course course) async {

    try{
      await _remortDataSource.addCourse(course);
      return const Right(null);
    } on ServerExceptionRz catch(err) {
      return Left( ServerFailureRz.fromException(err) );
    }
  }

  @override
  ResultFutureRz<List<Course>> getCourses() async {
    try{
      final courses = await _remortDataSource.getCourses();
      return Right(courses);
    } on ServerExceptionRz catch(err) {
      return Left(ServerFailureRz.fromException(err));
    }
  }

}