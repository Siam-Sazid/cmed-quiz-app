import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:get/get.dart';

import '../../../../../prefkey/pref_key.dart';
import '../../data/login_repository.dart';

class LoginController extends IBaseController {

  var isLoggedIn = false.obs;
  final IBaseRepository repository;
  LoginController({required this.repository});


  login(String userName, String password) {
    getStorage.write(PrefKey.KEY_IS_LOGGED_IN, true);
    repository.receiveData();
  }

  logout(){
    getStorage.write(PrefKey.KEY_IS_LOGGED_IN, false);
  }
}