import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/domain/repositories/auth_repository.dart';

class ForgotPassword extends UsecaseWithParameters<void, String> {

  const ForgotPassword(this._repository);

  final AuthRepository _repository;

  @override
  ResultFutureRz<void> call(String parameter) {
    return _repository.forgotPassword(parameter);
  }

}