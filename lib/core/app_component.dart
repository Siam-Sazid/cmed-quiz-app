import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/language/languages.dart';
import 'package:cmed_user_app_flutter/main/auth/login/controller/login_binding.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../route/app_routes.dart';
import 'app_provider.dart';

class AppComponent extends StatefulWidget {
  final CMEDApp? cmedApp;

  const AppComponent({Key? key, required this.cmedApp}) : super(key: key);

  @override
  State createState() => AppComponentState(cmedApp);
}

class AppComponentState extends State<AppComponent> {
  final CMEDApp? cmedApp;
  String countryCode = 'US';
  String languageCode = 'en';

  AppComponentState(this.cmedApp) {
    countryCode = cmedApp?.getStorage?.read(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED) ? 'US' : 'BD';
    languageCode = cmedApp?.getStorage?.read(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED) ? 'en' : 'bn';
  }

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
    return AppProvider(cmedApp: cmedApp, child: materialApp());
  }

  Widget materialApp() {
    return GetMaterialApp(
      title: Environment.environment?.appName ?? "",
      debugShowCheckedModeBanner: false,
      translations: Languages(),
      locale: Locale(languageCode, countryCode),
      fallbackLocale: Locale(languageCode, countryCode),
      initialRoute: '/',
      initialBinding: LoginBinding(),
      getPages: AppRoutes().getPages(),
      theme: cmedApp?.getStorage?.read(PrefKey.KEY_IS_DARK_THEME) ? ThemeData.dark(): Environment.environment?.theme ,
      darkTheme: ThemeData.dark()
          .copyWith(primaryColor: Environment.environment?.primaryAccent),
    );
  }
}
