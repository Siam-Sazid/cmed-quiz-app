import 'package:cmed_user_app_flutter/core/application.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import '../api/api_client.dart';

class CMEDApp extends Application {
  GetStorage? getStorage;
  ApiClient? _apiClient;

  @override
  Future<void> onCreate() async {
    _initLog();
    _initApiClient();
    await _initGetStorage();
  }

  @override
  Future<void> onTerminate() async {}

  Future<void> _initGetStorage() async {
    await GetStorage.init();
    getStorage = GetStorage();
   if(getStorage?.read(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED) == null){
     getStorage?.write(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED, true);
   }

    if(getStorage?.read(PrefKey.KEY_IS_DARK_THEME) == null){
      getStorage?.write(PrefKey.KEY_IS_DARK_THEME, false);
    }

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
