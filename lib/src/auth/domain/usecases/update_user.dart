import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';

class UpdateUser extends UsecaseWithParameters<void, UpdateUserParameters>{

  UpdateUser(this._repository);

  final AuthRepository _repository;
  @override
  ResultFutureRz<void> call(UpdateUserParameters parameter) {
    return _repository.updateUser(
      action: parameter.action,
      userData: parameter.userData,
    );
  }

}

class UpdateUserParameters extends Equatable {
  
  const UpdateUserParameters({required this.action, required this.userData});

  // const UpdateUserParameters.empty() : action = UpdateUserAction.displayName, userData = '';
  //Or:
  const UpdateUserParameters.empty() : this (
    action: UpdateUserAction.displayName,
    userData: '',
  );

  final UpdateUserAction action;
  final dynamic userData;

  @override
  List<Object?> get props => [action, userData];

}