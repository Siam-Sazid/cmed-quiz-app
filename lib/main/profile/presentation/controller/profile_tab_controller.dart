
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../auth/login/domain/dto/user_profile_dto.dart';


class ProfileTabController extends IProfileController  with SingleGetTickerProviderMixin {
  late TabController tabController;
  ProfileTabController({repository}):super(repository);

  @override
  void onInit() {
    tabController = TabController(vsync: this, length: 3);
    super.onInit();
  }
}
