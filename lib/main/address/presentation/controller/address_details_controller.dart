import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../profile/presentation/view/personal_profile_page.dart';
import '../../data/i_address_repository.dart';
import '../../domain/dto/address_dto.dart';
import '../../domain/dto/union_dto.dart';

class AddressDetailsController extends IBaseController {
  final IAddressRepository repository;

  AddressDetailsController({required this.repository});

  dynamic argumentData = Get.arguments;
  var address = Address().obs;
  var division = Division().obs;
  var district = District().obs;
  var thana = Upazila().obs;
  var union = Union().obs;

  late TextEditingController detailsAddressController;

  List<Division> divisionList = [];
  List<District> districtList = [];
  List<Upazila> upazilaList = [];
  List<Union> unionList = [];

  @override
  void onInit() {
    super.onInit();
    initInitialValue();
    getDivision();
    getDistrictByDivision();
    getThanaByDistrict();
    getUnionByThana();
  }

  void initInitialValue() {
    address.value = argumentData[KEY_ADDRESS] ?? Address();
    division.value = address.value.addressDetails?.division ?? Division();
    district.value = address.value.addressDetails?.district ?? District();
    thana.value = address.value.addressDetails?.upazila ?? Upazila();
    union.value = address.value.addressDetails?.union ?? Union();
    detailsAddressController =
        TextEditingController(text: address.value.address);
  }

  getDivision() {
    repository
        .getDivision(AllUrl.getDivisionUrl(
            ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE))
        .then((value) => {
              if (value != null && value is List<Division>)
                {
                  divisionList.clear(),
                  if (division.value.id != null)
                    {
                      for (Division d in value)
                        {d.isSelected = d.id == division.value.id}
                    },
                  divisionList = value
                }
              else
                {
                  CMEDToastUtils.showErrorToast(
                      'message_division_fetch_failed'.tr)
                }
            });
  }

  getDistrictByDivision() {
    if (division.value.id == null) return;
    String url = AllUrl.getDistrictByDivisionUrl(division.value.id!,
        ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    repository.getDistrict(url).then((value) => {
          if (value != null && value is List<District>)
            {
              districtList.clear(),
              if (district.value.id != null)
                {
                  for (District d in value)
                    {d.isSelected = d.id == district.value.id}
                },
              districtList = value,
            }
          else
            {CMEDToastUtils.showErrorToast('message_district_fetch_failed'.tr)}
        });
  }

  getThanaByDistrict() {
    if (district.value.id == null) return;
    String url = AllUrl.getThanaUrlByDistict(district.value.id!,
        ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    repository.getUpazilla(url).then((value) => {
          if (value != null && value is List<Upazila>)
            {
              upazilaList.clear(),
              if (thana.value.id != null)
                {
                  for (Upazila d in value)
                    {d.isSelected = d.id == thana.value.id}
                },
              upazilaList = value,
            }
          else
            {
              CMEDToastUtils.showErrorToast(
                  'message_upazila_thana_fetch_failed'.tr)
            }
        });
  }

  getUnionByThana() {
    if (thana.value.id == null) return;
    String url = AllUrl.getUnionsByThanaUrl(thana.value.id!,
        ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    repository.getUnion(url).then((value) => {
          if (value != null && value is List<Union>)
            {
              unionList.clear(),
              if (union.value.id != null)
                {
                  for (Union d in value) {d.isSelected = d.id == union.value.id}
                },
              unionList = value,
            }
          else
            {
              CMEDToastUtils.showErrorToast(
                  'message_union_ward_fetch_failed'.tr)
            }
        });
  }

  updateAddress() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository
        .update(
            AllUrl.getUpdateAddressUrl(address.value.id!),
            Address(
                    divisionId: division.value.id,
                    districtId: district.value.id,
                    upazilaId: thana.value.id,
                    unionId: union.value.id,
                    address: detailsAddressController.value.text)
                .toJson())
        .then((value) => {
              if (value != null && value is Address)
                {
                  CMEDToastUtils.showSuccessToast(
                      'message_address_update_successful'.tr),
                  Get.back(result: [
                    {
                      KEY_ADDRESS_ID: value.id,
                      KEY_IS_NEW_ADDRESS: false,
                    }
                  ])
                }
              else
                {
                  CMEDToastUtils.showErrorToast(
                      'message_address_update_failed'.tr)
                },
              isLoading.value = false,
            });
  }

  addAddress() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository
        .sendData(
            AllUrl.getSaveAddressUrl(),
            Address(
                    divisionId: division.value.id,
                    districtId: district.value.id,
                    upazilaId: thana.value.id,
                    unionId: union.value.id,
                    address: detailsAddressController.value.text)
                .toJson())
        .then((value) => {
              if (value != null && value is Address)
                {
                  CMEDToastUtils.showSuccessToast(
                      'message_address_add_successful'.tr),
                  Get.back(result: [
                    {
                      KEY_ADDRESS_ID: value.id,
                      KEY_IS_NEW_ADDRESS: true,
                    }
                  ])
                }
              else
                {
                  CMEDToastUtils.showErrorToast('message_address_add_failed'.tr)
                },
              isLoading.value = false,
            });
  }
}
