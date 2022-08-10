import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../env/environment.dart';
import '../prefkey/pref_key.dart';

abstract class IRemoteDataProvider extends GetConnect implements IDataProvider {
  GetStorage getStorage = GetStorage();

  void initDecoder(Decoder? defaultDecoder, {String? accessToken}) {
    httpClient.defaultDecoder = defaultDecoder;
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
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

  getDataWithAuthorization<T>(url) {
    return get<T>(url, headers: _getAuthorization());
  }

  postData<T>(url, data) {
    return post<T>(url, data);
  }

  postDataWithAuthorization<T>(url, data) {
    return post<T>(url, data, headers: _getAuthorization());
  }
}
