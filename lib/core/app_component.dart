import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/language/languages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../route/app_routes.dart';
import 'app_provider.dart';

class AppComponent extends StatefulWidget{
  final CMEDApp? cmedApp;
  const AppComponent({Key? key,required this.cmedApp }) : super(key: key);

  @override
  State createState() => AppComponentState(cmedApp);
}

class AppComponentState extends State<AppComponent> {
  final CMEDApp? cmedApp;

  AppComponentState(this.cmedApp);

  @override
  void dispose() async {
    super.dispose();
    await cmedApp?.onTerminate();
  }

  @override
  Widget build(BuildContext context) {
    return _appProvider();
  }

  Widget _appProvider() {
    return AppProvider(
        cmedApp: cmedApp,
        child: materialApp());
  }

  Widget materialApp() {
    return GetMaterialApp(
      title: Environment.environment?.appName ?? "",
      debugShowCheckedModeBanner: false,
      translations: Languages(),
      locale: const Locale('en','US'),
      fallbackLocale: const Locale('en','US'),
      initialRoute: '/',
      getPages: AppRoutes().getPages(),
      theme: Environment.environment?.theme ?? ThemeData(
        primarySwatch: Colors.red,
      ),
      darkTheme: ThemeData.dark().copyWith(primaryColor: Environment.environment?.primaryAccent),
    );
  }
}