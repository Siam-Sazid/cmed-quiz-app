import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/notification/data/notification_api_data_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import 'package:get_storage/get_storage.dart';

import '../../../prefkey/pref_key.dart';

class FirebaseTokenHelper extends NotificationDataProvider {
  void _saveFirebaseToken(String token) {
    GetStorage().write(PrefKey.keyFCMToken, token);
  }

  void _sendFirebaseTokenToServer(String token) {
    _saveFirebaseToken(token);
    sendFCMTokenRemote(AllUrl.sendFCMTokenUrl(token)).then((value) {
      debugPrint((value as Response).statusCode.toString());
    });
  }

  void firebaseTokenRegister(String? token) {
    if (token?.isEmpty ?? false) return;
    if (GetStorage().read(PrefKey.keyIsLoggedIn) == true) {
      _sendFirebaseTokenToServer(token!);
    } else {
      _saveFirebaseToken(token!);
    }
  }
}
