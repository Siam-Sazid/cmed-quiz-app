
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProfileTabController extends IProfileController  with SingleGetTickerProviderMixin {
  late TabController tabController;
  ProfileTabController({repository}):super(repository);

  @override
  void onInit() {
    tabController = TabController(vsync: this, length: 3);
    super.onInit();
  }
}