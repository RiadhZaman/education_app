import 'package:education_app/core/common/app/providers/tab_navigator_provider.dart';
import 'package:education_app/core/common/app/providers/user_provider.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

extension ContextExtensionRz on BuildContext {

  ThemeData get themeRz => Theme.of(this);

  MediaQueryData get mediaQueryRz => MediaQuery.of(this);

  Size get sizeRz => mediaQueryRz.size;

  double get widthRz => sizeRz.width;

  double get heightRz => sizeRz.height;

  UserProvider get userProviderRz => read<UserProvider>();

  LocalUser? get currentUserRz => userProviderRz.user;

  TabNavigator get tabNavigator => read<TabNavigator>();

  void popRz() => tabNavigator.popPage();

  void pushRz(Widget page) => tabNavigator.pushPage( TabItem(child: page) );

}