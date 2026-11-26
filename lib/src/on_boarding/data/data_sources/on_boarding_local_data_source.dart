import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/utils/consts.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class OnBoardingLocalDataSource {

  const OnBoardingLocalDataSource();

  Future<void> cacheFirstTimer();
  Future<bool> checkIfUserIsFirstTimer();
}

class OnBoardingLocalDataSourceImplementation extends OnBoardingLocalDataSource {

  OnBoardingLocalDataSourceImplementation(this._sharedPreferences);

  final SharedPreferences _sharedPreferences;

  @override
  Future<void> cacheFirstTimer() async {
    try {
      await _sharedPreferences.setBool(kFirstTimerKey, false);
    } catch(error) {
      throw CacheExceptionRz(message: error.toString());
    }

  }

  @override
  Future<bool> checkIfUserIsFirstTimer() async {
    try {
      return _sharedPreferences.getBool(kFirstTimerKey) ?? true;
    } catch (error) {
      throw CacheExceptionRz(message: error.toString());
    }

  }

}