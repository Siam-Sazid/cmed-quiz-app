import 'package:cmed_user_app_flutter/basepaginationcontroller/base_pagination_controller.dart';
import 'package:cmed_user_app_flutter/main/address/data/address_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../utils/toast_utils.dart';
import '../../../address/domain/dto/district_dto.dart';
import '../../../address/domain/dto/division_dto.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';

class SearchListController extends BasePaginationController {
  dynamic argumentData = Get.arguments;

  var division = Division().obs;
  var district = District().obs;

  List<Division> divisionList = [];
  List<District> districtList = [];
  List<District> filteredDistrictList = [];

  final GlobalKey<FormState> searchFormKey = GlobalKey<FormState>();
  late TextEditingController searchTextEditController;

  var facilityList = <FacilityDTO>[].obs;
  final TelemedicineRepository repository;
  final AddressRepository addressRepository;
  var facilityCode = "".obs;
  var title = "".obs;
  var imagePath = "assets/images/search/medicine.svg".obs;

  late int pageNo = 0;

  SearchListController(
      {required this.repository, required this.addressRepository});

  @override
  void onInit() {
    super.onInit();
    searchTextEditController = TextEditingController();
    facilityCode.value = argumentData[0];
    imagePath.value = argumentData[1];
    if (facilityCode.value == 'BLOOD_BANK') {
      title.value = 'label_blood_bank'.tr;
    } else if (facilityCode.value == 'HOSPITAL') {
      title.value = 'label_hospital'.tr;
    } else if (facilityCode.value == 'AMBULANCE') {
      title.value = 'label_ambulance'.tr;
    } else if (facilityCode.value == 'HEALTHY_LIFESTYLE') {
      title.value = 'label_healthy_lifestyle'.tr;
    } else if (facilityCode.value == 'SUSASTHO_SEBA_KENDRO') {
      title.value = 'label_susastho_seba_kendro'.tr;
    }
    getDivisionList();
    getAllDistrict();
    getSearchResult();
  }

  getSearchResult() {
    if (isLoading.isTrue) return;
    pageNo = 0;
    String url = AllUrl.getFacilitiesUrlByType("", facilityCode.value,
        ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.SMALL_PAGE_SIZE);
    if (district.value.id != null) {
      url = AllUrl.getFacilitiesByDistrictUrl(
          facilityCode.value,
          district.value.id!,
          ApiConstant.DEFAULT_PAGE_NUMBER,
          ApiConstant.SMALL_PAGE_SIZE);
    } else if (division.value.id != null) {
      url = AllUrl.getFacilitiesByDivisionUrl(
          facilityCode.value,
          division.value.id!,
          ApiConstant.DEFAULT_PAGE_NUMBER,
          ApiConstant.SMALL_PAGE_SIZE);
    }

    isLoading.value = true;
    repository.receiveData(url).then((value) {
      isLoading.value = false;
      if (value != null) {
        facilityList.clear();
        facilityList.value = value;
        debugPrint("value:$value");
      } else {
        facilityList.clear();
        facilityList.value = [];
      }
    });
  }

  @override
  void scrollListener() {
    if (isLoadMore()) {
      pageNo = pageNo + 1;

      String url = AllUrl.getFacilitiesUrlByType("",
          facilityCode.value, pageNo, ApiConstant.SMALL_PAGE_SIZE);
      if (district.value.id != null) {
        url = AllUrl.getFacilitiesByDistrictUrl(facilityCode.value,
            district.value.id!, pageNo, ApiConstant.SMALL_PAGE_SIZE);
      } else if (division.value.id != null) {
        url = AllUrl.getFacilitiesByDivisionUrl(facilityCode.value,
            division.value.id!, pageNo, ApiConstant.SMALL_PAGE_SIZE);
      }

      if (searchTextEditController.text.isNotEmpty) {
        url = AllUrl.getFacilitiesUrlByType(
            searchTextEditController.text,
            facilityCode.value,
            ApiConstant.DEFAULT_PAGE_NUMBER,
            ApiConstant.SMALL_PAGE_SIZE);
        if (district.value.id != null) {
          url = AllUrl.getFacilitiesByTypeDistrictUrl(
              searchTextEditController.text,
              facilityCode.value,
              district.value.id!,
              ApiConstant.DEFAULT_PAGE_NUMBER,
              ApiConstant.SMALL_PAGE_SIZE);
        } else if (division.value.id != null) {
          url = AllUrl.getFacilitiesByTypeDivisionUrl(
              searchTextEditController.text,
              facilityCode.value,
              division.value.id!,
              ApiConstant.DEFAULT_PAGE_NUMBER,
              ApiConstant.SMALL_PAGE_SIZE);
        }
      }

      repository.receiveData(url).then((value) {
        if (value != null) {
          facilityList.addAll(value);
          debugPrint("value:$value");
        }
      });
    }
  }

  bool isLoadingDivision = false;

  getDivisionList() {
    if (isLoadingDivision || divisionList.isNotEmpty) return;
    isLoadingDivision = true;
    addressRepository
        .getDivision(AllUrl.getDivisionUrl(
            ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE))
        .then((value) {
      isLoadingDivision = false;
      if (value != null) {
        divisionList.clear();
        List<Division> list = [
          Division(
            id: null,
            nameBn: 'label_all'.tr,
            nameEn: 'label_all'.tr,
          )
        ];
        list.addAll(value);
        if (division.value.id != null) {
          for (Division d in list) {
            d.isSelected = d.id == division.value.id;
          }
        }
        divisionList = list;
        debugPrint(divisionList.map((e) => e.nameBn).toString());
      } else {
        CMEDToastUtils.showErrorToast(
            'Division fetch fail. Please check your internet connection and try again.');
      }
    });
  }

  bool isLoadingDistrict = false;

  getAllDistrict() {
    if (isLoadingDistrict || districtList.isNotEmpty) return;
    isLoadingDistrict = true;
    pageNo = 0;
    String url = AllUrl.getDistrictUrl(
        ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    addressRepository.getDistrict(url).then((value) {{
          isLoadingDistrict = false;
          if (value != null)
            {
              districtList.clear();
              List<District> list = [
                District(
                  id: null,
                  nameBn: 'label_all'.tr,
                  nameEn: 'label_all'.tr,
                )
              ];
              list.addAll(value);
              if (district.value.id != null)
                {
                  for (District d in list)
                    {d.isSelected = d.id == district.value.id;}
                }
              districtList = list;
              filteredDistrictList.clear();
              filteredDistrictList.addAll(districtList);
            }
          else
            {
              CMEDToastUtils.showErrorToast(
                  'District fetch fail. Please check your internet connection and try again.');
            }
        }
    });
  }

  void search(query) {
    if (isLoading.isTrue) return;
    pageNo = 0;
    String url = AllUrl.getFacilitiesUrlByType(query, facilityCode.value,
        ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.SMALL_PAGE_SIZE);
    if (district.value.id != null) {
      url = AllUrl.getFacilitiesByTypeDistrictUrl(
          query,
          facilityCode.value,
          district.value.id!,
          ApiConstant.DEFAULT_PAGE_NUMBER,
          ApiConstant.SMALL_PAGE_SIZE);
    } else if (division.value.id != null) {
      url = AllUrl.getFacilitiesByTypeDivisionUrl(
          query,
          facilityCode.value,
          division.value.id!,
          ApiConstant.DEFAULT_PAGE_NUMBER,
          ApiConstant.SMALL_PAGE_SIZE);
    }

    repository.receiveData(url).then((value) {
      if (value != null) {
        facilityList.clear();
        facilityList.addAll(value);
        debugPrint("value:$value");
      }
    });
  }

  getDistrictListByDivision() {
    if (division.value.id == null && districtList.isEmpty) return;
    filteredDistrictList.clear();
    if (division.value.id == null) {
      filteredDistrictList.addAll(districtList);
      return;
    }
    filteredDistrictList.addAll(districtList
        .where((element) => element.divisionId == division.value.id || element.id == null)
        .toList());
  }

  @override
  void onClose() {
    super.onClose();
    searchTextEditController.dispose();
  }
}
