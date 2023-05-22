import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:get/get.dart';

import '../../../../../base/base_repositroy.dart';
import '../../../../../widget/ads/data/i_ads_repository.dart';

class BpDeviceConnectionController extends IBaseController{

  var isVisible = false.obs;
  final IBaseRepository repository;
  final IAdsBaseRepository? adsRepository;

  BpDeviceConnectionController({required this.repository,required this.adsRepository});

}