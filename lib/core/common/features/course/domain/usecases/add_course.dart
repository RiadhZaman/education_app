import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/common/features/course/domain/repositories/course_repository.dart';
import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';

class AddCourse extends UsecaseWithParameters<void, Course> {

  AddCourse({required CourseRepository repository}) : _repository = repository;

  final CourseRepository _repository;

  @override
  ResultFutureRz<dynamic> call(Course parameter) async => _repository.addCourse(parameter);

}