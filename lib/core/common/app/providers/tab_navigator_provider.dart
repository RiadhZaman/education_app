import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class TabNavigator extends ChangeNotifier {

  TabNavigator(this._initialPage){
    _navigationStuck.add(_initialPage);
  }

  final TabItem _initialPage;
  final List<TabItem> _navigationStuck = [];

  TabItem get currentPage => _navigationStuck.last;

  // void pushPage(Widget page) {
  //   _navigationStuck.add( TabItem(child: page) );
  //   notifyListeners();
  // }

  void pushPage(TabItem page) {
    _navigationStuck.add( page );
    notifyListeners();
  }

  void popPage() {
    if ( _navigationStuck.length > 1 ) _navigationStuck.removeLast();
    notifyListeners();
  }

  void popToRoot() {
    _navigationStuck..clear()..add(_initialPage);
    notifyListeners();
  }
  void popTo(TabItem page) {
    _navigationStuck.remove(page);
    notifyListeners();
  }

  void popUntil(TabItem? page) {
    if(page == null) popToRoot();
    if(_navigationStuck.length > 1) {
      _navigationStuck.removeRange( 1, _navigationStuck.indexOf(page!) + 1 );
      notifyListeners();
    }
  }

  void pushAndRemoveUntil(TabItem page) {
    _navigationStuck..clear()..add(page);
    notifyListeners();
  }
}

//For finding our navigator using context:
class TabNavigatorProvider extends InheritedNotifier<TabNavigator> {
  const TabNavigatorProvider({required this.navigator, required super.child, super.key})
      : super(notifier: navigator);

  final TabNavigator navigator;

  // static TabNavigatorProvider? of(BuildContext context) {
  //   return context.dependOnInheritedWidgetOfExactType<TabNavigatorProvider>();  // It will go to widget tree and find out this 'TabNavigatorProvider'.
  // }

  static TabNavigator? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TabNavigatorProvider>()!.navigator;
  }
}

class TabItem extends Equatable {

  TabItem({ required this.child}) : id = const Uuid().v1();

  final Widget child;
  final String id;

  @override
  List<Object?> get props => [ id ];
}