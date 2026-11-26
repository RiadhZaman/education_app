import 'package:education_app/core/common/app/providers/tab_navigator_provider.dart';
import 'package:education_app/core/common/views/persistent_view.dart';
import 'package:education_app/src/profile/presentation/views/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardController extends ChangeNotifier {
  final List<Widget> _screens = [
    ChangeNotifierProvider(
      create: (_) => TabNavigator( TabItem( child: const Placeholder() ) ),
      child: const PersistentViewRz(),
    ),

    ChangeNotifierProvider(
      create: (_) => TabNavigator( TabItem( child: const Placeholder() ) ),
      child: const PersistentViewRz(),
    ),

    ChangeNotifierProvider(
      create: (_) => TabNavigator( TabItem( child: const Placeholder() ) ),
      child: const PersistentViewRz(),
    ),

    ChangeNotifierProvider(
      create: (_) => TabNavigator( TabItem( child: const ProfileView(), ) ),
      child: const PersistentViewRz(),
    ),
  ];

  int _currentPageIndex = 3;  //Here 3 because after login we wants to go profile page.

  List<int> _indexHistory = [0];

  List<Widget> get screens => _screens;

  int get currentScreenIndex => _currentPageIndex;

  void changeIndex(int index) {

    if (_currentPageIndex == index) return;

    _currentPageIndex = index;
    _indexHistory.add(index);

    notifyListeners();
  }

  void goBack() {

    if( _indexHistory.length == 1 ) return;
    
    _indexHistory.removeLast();
    _currentPageIndex = _indexHistory.last;

    notifyListeners();
  }

  void resetIndex() {
    _indexHistory = [0];
    _currentPageIndex = 0;  //After reset use we wants to go home page.

    notifyListeners();
  }

}