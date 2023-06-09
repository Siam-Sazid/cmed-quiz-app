import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../widget/ads/data/i_ads_repository.dart';


class ScreeningReportHomeController extends IBaseController {
  var doctorInfoList = [].obs;
  final IBaseRepository repository;
  final IAdsBaseRepository? adsRepository;

  ScreeningReportHomeController({required this.repository,this.adsRepository});

  @override
  void onInit(){
    super.onInit();
    getAvailableDoctorList();
  }

  getAvailableDoctorList() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    adsRepository?.receiveData(AllUrl.getAvailableDoctorListUrl()).then((value) {
      isLoading.value = false;
      if (value != null) {
        doctorInfoList.value = value;
        debugPrint("value:$value");
      }
    });
  }

}
