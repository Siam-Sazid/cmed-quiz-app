import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:get/get.dart';
import '../../../../../prefkey/pref_key.dart';

class LoginController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  LoginController({required this.repository});

  login(String userName, String password) {
    // getStorage.write(PrefKey.KEY_IS_LOGGED_IN, true);
    if(isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData().then((value) {
      isLoading.value = false;
    });
  }

  logout() {
    getStorage.write(PrefKey.KEY_IS_LOGGED_IN, false);
  }
}
