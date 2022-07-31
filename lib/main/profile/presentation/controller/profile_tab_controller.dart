
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class ProfileTabController extends IBaseController  with SingleGetTickerProviderMixin {
  late TabController tabController;
  final IBaseRepository? repository;
  ProfileTabController({ this.repository});

  @override
  void onInit() {
    tabController = TabController(vsync: this, length: 3);
    super.onInit();
  }
}