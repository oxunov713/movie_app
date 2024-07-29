import 'package:flutter/material.dart';

import 'home_screen.dart';

class HomeScope extends StatefulWidget {
  const HomeScope({super.key});

  static HomeInheritedWidget? maybeOf(BuildContext context, {bool listen = false}) => listen
      ? context.dependOnInheritedWidgetOfExactType<HomeInheritedWidget>()
      : context.getElementForInheritedWidgetOfExactType<HomeInheritedWidget>()?.widget as HomeInheritedWidget?;

  static Never _notFoundStateOfType() => throw ArgumentError(
        'Out of scope, not found state of type _HomeScopeState',
        'out_of_scope',
      );

  static _HomeScopeState of(BuildContext context, {bool listen = false}) =>
      maybeOf(context, listen: listen)?.state ?? _notFoundStateOfType();

  @override
  State<HomeScope> createState() => _HomeScopeState();
}

class _HomeScopeState extends State<HomeScope> {
  late final PageController controller;
  int pageNumber = 0;

  late final FocusNode focus;

  void pageChange(int index) {
    pageNumber = index;

    controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.linear,
    );

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    controller = PageController();
    focus = FocusNode(debugLabel: 'search_text_field_focus');
  }

  @override
  void dispose() {
    controller.dispose();
    focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HomeInheritedWidget(
      state: this,
      child: const HomeScreen(),
    );
  }
}

class HomeInheritedWidget extends InheritedWidget {
  const HomeInheritedWidget({
    required super.child,
    required this.state,
    super.key,
  });

  final _HomeScopeState state;

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) => true;
}
