import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../data/i_health_record_base_repository.dart';

class HealthRecordController extends IBaseController {
  var cmedAddList = [].obs;
  final IHealthRecordBaseRepository repository;

  HealthRecordController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getCmedAdds();
  }

  getCmedAdds() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveCmedAdds(AllUrl.getCmedAddListUrl()).then((value) {
      isLoading.value = false;
      cmedAddList.value = value;
      debugPrint(value);
    });
  }
}
