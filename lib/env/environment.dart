

import 'package:cmed_user_app_flutter/core/app_component.dart';
import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:flutter/material.dart';

enum EnvType { DEVELOPMENT, STAGING, PRODUCTION }

class Environment {
  static Environment? environment;
  CMEDApp? application;
  String? appName;
  String? baseUrl;
  Color primarySwatch = Colors.greenAccent;
  Color primaryAccent = Colors.green;
  EnvType environmentType = EnvType.DEVELOPMENT;
  ThemeData theme =  ThemeData(
   primaryColor:  Colors.greenAccent,
   primarySwatch: Colors.green,
 );


  Environment(CMEDApp? app,this.appName,this.baseUrl) {
    application = app;
    environment = this;
    _init();
  }

  _init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await application?.onCreate();
    runApp(AppComponent(cmedApp: application));
  }
}