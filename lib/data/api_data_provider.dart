import 'dart:async';
import 'dart:io';

import 'package:cmed_user_app_flutter/appinfo/app_info.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/widget/dialog/cmed_dialog.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/request/request.dart';
import 'package:get_storage/get_storage.dart';
import '../api/api_constant.dart';
import '../env/environment.dart';
import '../prefkey/pref_key.dart';
import '../utils/toast_utils.dart';
import '../utils/url_utils.dart';


abstract class IRemoteDataProvider extends GetConnect implements IDataProvider {
  GetStorage getStorage = GetStorage();
  LoggedUserDTO? loggedUserDTO;

  static const KEY_APP_VERSION_CODE = 'x-supported-min-android-cmed-user-app-version';
  static const KEY_IOS_APP_VERSION_CODE = 'x-supported-min-ios-cmed-user-app-version';

  void initDecoder(Decoder? defaultDecoder, {String? accessToken, bool? checkVersionUpdate = false}) {
    httpClient.defaultDecoder = defaultDecoder;
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;

    httpClient.addRequestModifier(requestModifier);

    if ((checkVersionUpdate ?? false)) {
      httpClient.addResponseModifier((request, response) {
        String versionKey = Platform.isIOS ? KEY_IOS_APP_VERSION_CODE : KEY_APP_VERSION_CODE;
        if (response.headers != null && (response.headers?.containsKey(versionKey) ?? false)) {
          int updatedAppVersionCode = int.parse(response.headers![versionKey] ?? '1500');
          int currentAppVersionCode = 1000;
          AppInfo.getVersionNumber().then((value) => {
            currentAppVersionCode = int.parse((value.replaceAll(".", "")).replaceAll(" - production", "")),
            showVersionUpdateDialog(updatedAppVersionCode, currentAppVersionCode),
          });
        }
        return response;
      });
    }

    if (getStorage.read(PrefKey.keyLoggedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO));
    }
  }

  FutureOr<Request> requestModifier(request) async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile || connectivityResult == ConnectivityResult.wifi) {
      return request;
    } else {
      throw('message_no_internet'.tr);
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
    //return {"Authorization": "Bearer ${getStorage.read(PrefKey.keyAccessToken) ?? ''}", 'Content-type': contentType ?? 'application/json', 'Accept': 'application/json'};
    return {"Authorization": "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhdWQiOlsib2F1dGgyLXJlc291cmNlIl0sInBob25lIjoiMDEyMDAwMDg4NTciLCJ1c2VyX25hbWUiOiJzc2tfYWdlbnQxNSIsInNjb3BlIjpbInJlYWQiLCJ3cml0ZSIsInRydXN0Il0sImxhc3RfbmFtZSI6bnVsbCwiaWQiOjQxODU4ODksImV4cCI6MTY4NjkzMTAwMywiZmlyc3RfbmFtZSI6IlNTSyBBZ2VudCAxNSIsImF1dGhvcml0aWVzIjpbIkFDQ0VTU19VU0VSX1JFU09VUkNFUyIsIkFDQ0VTU19BR0VOVF9BUFAiLCJBQ0NFU1NfU1NLX0FHRU5UX0FQUCIsIk1FQVNVUkVfVVNFUl9WSVRBTFMiXSwianRpIjoiNGE4ZWY2YjgtNDM3OC00N2Q0LWEyZjMtMTA3MTRkMjcxY2NjIiwiY2xpZW50X2lkIjoiY2xpZW50X2lkIiwidXNlcm5hbWUiOiJzc2tfYWdlbnQxNSJ9.NsaUTYPXV_x1W3AWicXnOlR6V6a_R8ncMDYYLXTsf7w", 'Content-type': contentType ?? 'application/json', 'Accept': 'application/json'};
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


