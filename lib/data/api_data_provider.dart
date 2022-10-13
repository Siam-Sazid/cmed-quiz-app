import 'dart:io';

import 'package:cmed_user_app_flutter/appinfo/app_info.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/widget/dialog/cmed_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../env/environment.dart';
import '../prefkey/pref_key.dart';
import '../utils/url_utils.dart';

abstract class IRemoteDataProvider extends GetConnect implements IDataProvider {
  GetStorage getStorage = GetStorage();
  LoggedUserDTO? loggedUserDTO;

  static const KEY_APP_VERSION_CODE = 'x-supported-min-android-cmed-user-app-version';
  static const KEY_IOS_APP_VERSION_CODE = 'x-supported-min-android-ios-cmed-user-app-version';

  void initDecoder(Decoder? defaultDecoder, {String? accessToken, bool? checkVersionUpdate = false}) {
    httpClient.defaultDecoder = defaultDecoder;
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
    if ((checkVersionUpdate ?? false) && !kDebugMode) {
      httpClient.addResponseModifier((request, response) {
        String versionKey = Platform.isIOS ? KEY_IOS_APP_VERSION_CODE : KEY_APP_VERSION_CODE;
        if (response.headers != null && (response.headers?.containsKey(versionKey) ?? false)) {
          int updatedAppVersionCode = int.parse(response.headers![versionKey] ?? '15000');
          int currentAppVersionCode = 1000;
          AppInfo.getVersionNumber().then((value) => {
                currentAppVersionCode = int.parse(value.replaceAll(".", "")),
                showVersionUpdateDialog(updatedAppVersionCode, currentAppVersionCode),
              });
        }
      });
    }
    if (getStorage.read(PrefKey.keyLoggedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO));
    }
  }

  void showVersionUpdateDialog(int updatedAppVersionCode, int currentAppVersionCode) {
    if (currentAppVersionCode < updatedAppVersionCode) {
      CMEDDialogs.showSingleButtonDialog(Platform.isIOS ? 'message_new_apple_app'.tr : 'message_new_android_app'.tr, positiveButtonText: 'label_update'.tr, cancelable: false, isGoBack: false,
          onButtonClick: () {
        if (Platform.isIOS) {
          UrlUtils.launchURL(UrlUtils.APPLE_STORE_URL);
        } else {
          UrlUtils.launchURL(UrlUtils.PLAY_STORE_URL);
        }
      });
    }
  }

  Map<String, String> _getAuthorization({String? contentType = 'application/json'}) {
    return {"Authorization": "Bearer ${getStorage.read(PrefKey.keyAccessToken) ?? ''}", 'Content-type': contentType ?? 'application/json', 'Accept': 'application/json'};
  }

  getData<T>(url) {
    return get<T>(url);
  }

  getDataWithAuthorization<T>(url, {String? contentType = 'application/json'}) {
    return get<T>(url, headers: _getAuthorization(contentType: contentType));
  }

  postData<T>(url, data, {String? contentType = 'application/json'}) {
    return post<T>(url, data, headers: {
      'Content-type': contentType ?? 'application/json',
    });
  }

  postMultipartData<T>(url, data, {Function? progress}) {
    return post<T>(url, data, headers: _getBearerToken(), uploadProgress: (percent) {
      if (progress != null) {
        progress(percent);
      }
    });
  }

  Map<String, String> _getBearerToken() {
    return {
      "Authorization": "Bearer ${getStorage.read(PrefKey.keyAccessToken) ?? ''}",
    };
  }

  postDataWithAuthorization<T>(url, data) {
    return post<T>(url, data, headers: _getAuthorization());
  }

  patchDataWithAuthorization<T>(url, {data, query}) {
    return patch<T>(url, data, query: query, headers: _getAuthorization());
  }

  patchDatawithAuthorization<T>(url, data) {
    return patch<T>(url, data, headers: _getAuthorization());
  }
}
