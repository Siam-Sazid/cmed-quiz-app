import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../prefkey/pref_key.dart';

class LoginController extends BaseController {

  GetStorage getStorage = GetStorage();
  var isLoggedIn = false.obs;

  login(String userName, String password) {
    getStorage.write(PrefKey.KEY_IS_LOGGED_IN, true);
  }

  logout(){

  }
}