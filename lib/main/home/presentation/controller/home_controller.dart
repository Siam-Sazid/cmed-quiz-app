import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class HomeController extends IBaseController{
  var doctorInfoList = [].obs;
  final IBaseRepository repository;
  HomeController({required this.repository});




  @override
  void onInit() {
    super.onInit();
    getSearchResult();
  }

  getSearchResult() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getDoctorInfoUpUrl()).then((value) {
      isLoading.value = false;
      doctorInfoList.value = value;
      debugPrint(value);
    });
  }

}