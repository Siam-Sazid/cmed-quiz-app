import 'package:cmed_user_app_flutter/core/app_component.dart';
import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';

import '../firebase_options.dart';

enum EnvType { DEVELOPMENT, STAGING, PRODUCTION }

class Environment {
  static Environment? environment;
  late CMEDApp application;
  late  String appName;
  late String baseUrl;
  late  MaterialColor primarySwatch = Colors.green;
  late Color primaryAccent = Colors.greenAccent;
  EnvType environmentType = EnvType.DEVELOPMENT;
  late ThemeData theme ;

  Environment(CMEDApp app, this.appName, this.baseUrl,this.primaryAccent, this.primarySwatch) {
    application = app;
    _initTheme();
    environment = this;
    _init();
  }

  _initTheme(){
    theme = ThemeData(
      primaryColor: primaryAccent,
      primarySwatch: primarySwatch,
    );
  }

  _init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await application.onCreate();
    WidgetsFlutterBinding.ensureInitialized();

    // Plugin must be initialized before using
    await FlutterDownloader.initialize(
        debug: true, // optional: set to false to disable printing logs to console (default: true)
        ignoreSsl: true // option: set to false to disable working with http links (default: false)
    );
    runApp(AppComponent(cmedApp: application));
  }
}
