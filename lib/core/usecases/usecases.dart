import 'package:education_app/core/utils/data_type_def.dart';

abstract class UsecaseWithParameters<Type, Parameter> {

  const UsecaseWithParameters();

  ResultFutureRz<Type> call(Parameter parameter);
}


abstract class UsecaseWithoutParameters<Type> {

  const UsecaseWithoutParameters();

  ResultFutureRz<Type> call();
}