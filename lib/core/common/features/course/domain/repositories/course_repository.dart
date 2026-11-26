import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/utils/data_type_def.dart';

abstract class CourseRepository {
  const CourseRepository();

  ResultFutureRz<List<Course>> getCourses();
  ResultFutureRz<void> addCourse(Course course);
}