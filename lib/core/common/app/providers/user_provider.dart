import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:flutter/material.dart';

/* Here we using Provider instead of Singleton so we need to place this provider
  top of the widget tree for accessing it any where of this app. So we place it
  before Material App widget on main.dart file.
 */
class UserProvider extends ChangeNotifier{
  LocalUserModel? _user;

  LocalUserModel? get user => _user;

  void initUser(LocalUserModel? user) {
    if( _user != user ) _user = user;
  }

  set user(LocalUserModel value) {
    if(_user != value) {
      _user = value;
      Future.delayed( Duration.zero, notifyListeners );  /* Here we user delayed
        because if we change user credential then we wait for a moment for not
        crashing system if there is another operations occurred based on user
        credential. */
    }
  }
}