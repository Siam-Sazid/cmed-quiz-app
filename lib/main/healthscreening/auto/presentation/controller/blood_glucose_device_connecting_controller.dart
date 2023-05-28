import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:get/get.dart';

import '../../../../../base/base_repositroy.dart';
import '../../../../../widget/ads/data/i_ads_repository.dart';

class BloodGlucoseDeviceConnectingController extends IBaseController{

  final IBaseRepository repository;
  final IAdsBaseRepository? adsRepository;

  BloodGlucoseDeviceConnectingController({required this.repository,required this.adsRepository});

}