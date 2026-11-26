import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/common/features/course/domain/repositories/course_repository.dart';
import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';

class GetCourses extends UsecaseWithoutParameters<List<Course>>{

  GetCourses({required CourseRepository repository}) : _repository = repository;

  final CourseRepository _repository;

  @override
  ResultFutureRz<List<Course>> call() async => _repository.getCourses();
}