import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../main/auth/login/domain/dto/user_dto.dart';
import '../prefkey/pref_key.dart';

abstract class IBaseController extends GetxController {
  GetStorage getStorage = GetStorage();
  LoggedUserDTO? loggedUserDTO;
  LoggedUserDTO? selectedUserDTO;
  var isLoading = false.obs;
  var isSuccess = false.obs;
  var isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (getStorage.read(PrefKey.keyLoggedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO));
    }

    if (getStorage.read(PrefKey.keySelectedUserDTO) != null) {
      selectedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keySelectedUserDTO));
    }else {
      selectedUserDTO = loggedUserDTO;
    }
  }
}
