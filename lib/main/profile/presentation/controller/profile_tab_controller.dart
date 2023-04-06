
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/lifestyle_profile_controller.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/personal_profile_controller.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/view/medical_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'medical_profile_controller.dart';


class ProfileTabController extends IProfileController  with SingleGetTickerProviderMixin {
  late TabController tabController;
  ProfileTabController({repository}):super(repository);

  @override
  void onInit() {
    tabController = TabController(vsync: this, length: 3);
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
    Get.delete<PersonalProfileController>();
    Get.delete<MedicalProfileController>();
    Get.delete<LifeStyleProfileController>();
  }
}