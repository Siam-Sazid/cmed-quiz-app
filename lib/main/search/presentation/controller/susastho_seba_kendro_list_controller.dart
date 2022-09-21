import 'package:cmed_user_app_flutter/basepaginationcontroller/base_pagination_controller.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';

class SearchListController extends BasePaginationController {
  dynamic argumentData = Get.arguments;
  var searchList = <FacilityDTO>[].obs;
  var list = <FacilityDTO>[].obs;
  final TelemedicineRepository repository;
  var facilityCode = "".obs;
  var title = "".obs;
  var imagePath = "assets/images/search/medicine.svg".obs;

  late int pageNo = 0;

  SearchListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    facilityCode.value = argumentData[0];
    imagePath.value = argumentData[1];
    if (facilityCode.value == 'BLOOD_BANK') {
      title.value = "Blood Bank";
    } else if (facilityCode.value == 'HOSPITAL') {
      title.value = "Hospital";
    } else if (facilityCode.value == 'AMBULANCE') {
      title.value = "Ambulanc";
    } else if (facilityCode.value == 'HEALTHY_LIFESTYLE') {
      title.value = "Healthy Life Style";
    } else if (facilityCode.value == 'SUSASTHO_SEBA_KENDRO') {
      title.value = "Susastho Seba Kendro";
    }
    getSearchResult();
  }

  getSearchResult() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository
        .receiveData(AllUrl.getFacilitiesUrl(facilityCode.value,
            ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.SMALL_PAGE_SIZE))
        .then((value) {
      isLoading.value = false;
      if (value != null) {
        searchList.value = value;
        debugPrint("value:$value");
      }
    });
  }

  @override
  void scrollListener() {
    if (scrollController.offset >= scrollController.position.maxScrollExtent &&
        !scrollController.position.outOfRange) {
      pageNo = pageNo + 1;
      repository
          .receiveData(AllUrl.getFacilitiesUrl(
              facilityCode.value, pageNo, ApiConstant.SMALL_PAGE_SIZE))
          .then((value) {
        if (value != null) {
          list.clear();
          list.value = value;
          searchList.addAll(list);
          debugPrint("value:$value");
        }
      });
    }
  }
}
