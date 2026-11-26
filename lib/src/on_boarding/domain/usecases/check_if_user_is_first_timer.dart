import 'package:education_app/core/usecases/usecases.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/on_boarding/domain/repositories/on_boarding_repository.dart';

class CheckIfUserIsFirstTimer extends UsecaseWithoutParameters<bool> {

  CheckIfUserIsFirstTimer(this._onBoardingRepository);

  final OnBoardingRepository _onBoardingRepository;
  @override
  ResultFutureRz<bool> call() => _onBoardingRepository.checkIfUserIsFirstTimer();

}