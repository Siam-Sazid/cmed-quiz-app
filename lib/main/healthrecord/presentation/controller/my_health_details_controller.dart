import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../data/i_my_health_base_repository.dart';

class MyHealthDetailsController extends IBaseController {
  var measurementList = [].obs;
  final IMyHealthBaseRepository repository;

  MyHealthDetailsController({required this.repository});

  @override
  void onInit() {
    super.onInit();;
  }
}
