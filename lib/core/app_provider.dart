import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:flutter/material.dart';

class AppProvider extends InheritedWidget {
  final CMEDApp? cmedApp;
  final Widget child;
  const AppProvider({Key? key,required this.child, this.cmedApp}) : super(key: key,child: child);

  @override
  bool updateShouldNotify(_) => true;

  static AppProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppProvider>();
  }

  static CMEDApp? getApplication(BuildContext context) {
    return of(context)?.cmedApp;
  }


}