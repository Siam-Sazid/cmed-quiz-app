import 'package:cmed_user_app_flutter/basepaginationcontroller/base_pagination_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../main/auth/login/domain/dto/user_dto.dart';
import '../prefkey/pref_key.dart';

abstract class IBaseController extends GetxController {
  GetStorage getStorage = GetStorage();
  LoggedUserDTO? loggedUserDTO;
  var selectedUserDTO = LoggedUserDTO().obs;
  var currentSelectedUser = LoggedUserDTO().obs;

  var isLoading = false.obs;
  var isSuccess = false.obs;
  var isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (getStorage.read(PrefKey.keyLoggedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO));
    }
    initSelectedUserDTO();
  }

  initSelectedUserDTO(){
    if (getStorage.read(PrefKey.keySelectedUserDTO) != null) {
      selectedUserDTO.value = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keySelectedUserDTO));
      getStorage.listenKey(PrefKey.keySelectedUserDTO, (value) {
        selectedUserDTO.value = LoggedUserDTO.fromJson(value);
        currentSelectedUser.value = LoggedUserDTO.fromJson(value);
      });
    } else {
      selectedUserDTO.value = loggedUserDTO??LoggedUserDTO();
    }
  }
}
