import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../base/base_repositroy.dart';
import '../../../../../widget/ads/data/i_ads_repository.dart';

class BloodGlucoseDeviceConnectionController extends IBaseController{
  var pressFlag = 1.obs;
  var stepTitle = "Step 1 Connect the glucometer".obs;
  var stepSubTitle = "Connect your glucometer to device".obs;
  Rx<IconData?>? iconTopLeft = Icons.shopping_bag.obs;
  Rx<IconData?>? iconBotRight = Icons.shopping_basket.obs;
  Rx<IconData?>? iconCenter = Icons.abc.obs;
  var isVisible = false.obs;
  final IBaseRepository repository;
  final IAdsBaseRepository? adsRepository;

  BloodGlucoseDeviceConnectionController({required this.repository,required this.adsRepository});

}