import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../env/environment.dart';
import '../prefkey/pref_key.dart';

abstract class IRemoteDataProvider extends GetConnect implements IDataProvider {
  GetStorage getStorage = GetStorage();
  LoggedUserDTO? loggedUserDTO;

  void initDecoder(Decoder? defaultDecoder, {String? accessToken}) {
    httpClient.defaultDecoder = defaultDecoder;
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
    if (getStorage.read(PrefKey.keyLoggedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO));
    }
  }

  Map<String, String> _getAuthorization(
      {String? contentType = 'application/json'}) {
    return {
      "Authorization":
          "Bearer ${getStorage.read(PrefKey.keyAccessToken) ?? ''}",
      'Content-type': contentType ?? 'application/json',
      'Accept': 'application/json'
    };
  }

  getData<T>(url) {
    return get<T>(url);
  }

  getDataWithAuthorization<T>(url,{String? contentType= 'application/json'}) {
    return get<T>(url, headers: _getAuthorization(contentType: contentType));
  }

  postData<T>(url, data, {String? contentType = 'application/json'}) {
    return post<T>(url, data,headers: { 'Content-type': contentType ?? 'application/json',});
  }

  postMultipartData<T>(url, data,{Function? progress}) {
    return post<T>(url, data,headers: _getBearerToken(),uploadProgress: (percent){
      if(progress!=null){
        progress(percent);
      }
    });
  }

  Map<String, String> _getBearerToken() {
    return {
      "Authorization":
      "Bearer ${getStorage.read(PrefKey.keyAccessToken) ?? ''}",
    };
  }



  postDataWithAuthorization<T>(url, data) {
    return post<T>(url, data, headers: _getAuthorization());
  }

  patchDataWithAuthorization<T>(url, {data, query}) {
    return patch<T>(url, data, query: query, headers: _getAuthorization());
  }
  patchDatawithAuthorization<T>(url,data) {
    return patch<T>(url, data, headers: _getAuthorization());
  }
}
