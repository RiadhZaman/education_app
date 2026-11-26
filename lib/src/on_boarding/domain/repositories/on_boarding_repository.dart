import 'package:education_app/core/utils/data_type_def.dart';

abstract class OnBoardingRepository {

  const OnBoardingRepository();

  ResultFutureRz<void> cacheFirstTimer();
  ResultFutureRz<bool> checkIfUserIsFirstTimer();
}