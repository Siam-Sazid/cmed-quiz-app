import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

abstract class BaseStatelessWidget extends StatelessWidget {
  GetStorage pref = GetStorage();

  BaseStatelessWidget({Key? key}) : super(key: key);

  LoggedUserDTO? getLoggedUserDTO() {
    if (pref.read(PrefKey.keyLoggedUserDTO) != null) {
      return LoggedUserDTO.fromJson(pref.read(PrefKey.keyLoggedUserDTO));
    }
    return LoggedUserDTO();
  }

  LoggedUserDTO? getSelectedDTO() {
    LoggedUserDTO? loggedUserDTO;
    if (pref.read(PrefKey.keySelectedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(pref.read(PrefKey.keySelectedUserDTO));
      pref.listenKey(PrefKey.keySelectedUserDTO, (value) {
        loggedUserDTO = LoggedUserDTO.fromJson(value);
      });
    }

    return loggedUserDTO ?? getSelectedDTO();
  }
}
