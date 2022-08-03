import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

abstract class BaseStatefulWidget extends StatefulWidget {
  GetStorage pref = GetStorage();
  BaseStatefulWidget({Key? key}) : super(key: key);

  LoggedUserDTO? getLoggedUserDTO(){
    return pref.read(PrefKey.keyLoggedUserDTO);
  }
  LoggedUserDTO? getSelectedDTO(){
    return pref.read(PrefKey.keySelectedUserDTO) ?? getLoggedUserDTO();
  }
  
}
