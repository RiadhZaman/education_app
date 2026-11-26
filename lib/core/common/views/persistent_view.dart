import 'package:education_app/core/common/app/providers/tab_navigator_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PersistentViewRz extends StatefulWidget {
  const PersistentViewRz({this.body, super.key});

  final Widget? body;

  @override
  State<PersistentViewRz> createState() => _PersistentViewRzState();
}

class _PersistentViewRzState extends State<PersistentViewRz> with AutomaticKeepAliveClientMixin {
  // We use this Mixin class because we want this page keep alive not rebuild when come to back this page.

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.body ?? context.watch<TabNavigator>().currentPage.child;
  }
}
