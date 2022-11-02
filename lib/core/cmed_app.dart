import 'package:cmed_user_app_flutter/core/application.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';

import '../api/api_client.dart';
import '../main/notification/firebase/NotificationUtils.dart';

class CMEDApp extends Application {
  GetStorage? getStorage;
  ApiClient? _apiClient;

  @override
  Future<void> onCreate() async {
    _initLog();
    _initApiClient();
    _initFirebaseNotification();
    await _initGetStorage();
  }

  @override
  Future<void> onTerminate() async {}

  Future<void> _initGetStorage() async {
    await GetStorage.init();
    getStorage = GetStorage();
   if(getStorage?.read(PrefKey.keyIsEnglishLanguageSelected) == null){
     getStorage?.write(PrefKey.keyIsEnglishLanguageSelected, true);
   }

    if(getStorage?.read(PrefKey.keyIsDarkTheme) == null){
      getStorage?.write(PrefKey.keyIsDarkTheme, false);
    }

  }

  void _initFirebaseNotification() {
    FirebaseMessaging.onMessage.listen(showFlutterNotification);

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('A new onMessageOpenedApp event was published!');
      // Navigator.pushNamed(
      //   context,
      //   '/message',
      //   arguments: MessageArguments(message, true),
      // );
    });
  }

  void _initApiClient() {
    _apiClient = ApiClient();
  }

  ApiClient? getApiClient() {
    if (_apiClient == null) _initApiClient();
    return _apiClient;
  }

  void _initLog() {
    Logger(
      printer: PrettyPrinter(),
    );
  }
}
