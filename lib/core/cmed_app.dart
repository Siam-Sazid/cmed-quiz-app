import 'package:cmed_user_app_flutter/core/application.dart';
import 'package:cmed_user_app_flutter/main/notification/firebase/FirebaseTokenHelper.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';

import '../api/api_client.dart';
import '../firebase_options.dart';
import '../main/notification/firebase/NotificationUtils.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await setupFlutterNotifications().then((value) =>  processNotification(message));
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  print('Handling a background message ${message.messageId}');
}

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
    if (getStorage?.read(PrefKey.keyIsEnglishLanguageSelected) == null) {
      getStorage?.write(PrefKey.keyIsEnglishLanguageSelected, true);
    }

    if (getStorage?.read(PrefKey.keyIsDarkTheme) == null) {
      getStorage?.write(PrefKey.keyIsDarkTheme, false);
    }
  }

  Future<void> _initFirebaseNotification() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    if (!kIsWeb) {
      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
      await setupFlutterNotifications();
    }

    var tokenHelper = FirebaseTokenHelper();

    FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
      tokenHelper.firebaseTokenRegister(fcmToken);
      // Note: This callback is fired at each app startup and whenever a new
      // token is generated.
    }).onError((err) {
      // Error getting token.
    });

    if (GetStorage().read(PrefKey.keyFCMToken) == null) {
      FirebaseMessaging.instance
          .getToken()
          .then((value) => tokenHelper.firebaseTokenRegister(value));
    }

    FirebaseMessaging.onMessage.listen(processNotification);

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('A new onMessageOpenedApp event was published!');
      // handleRedirection(message);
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
