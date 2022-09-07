import 'dart:convert';

import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../telemedicine/domain/dto/company_dto.dart';

class SettingsController extends IBaseController {
  var settingsItemList = [].obs;
  final IBaseRepository repository;
  var isEligibleForTelemedicine = false.obs;
  var companyDropdownList = <MasterDataDTO>[].obs;
  var companyList = <CompanyDTO>[].obs;

  SettingsController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getCompany();
  }

  getCompany() {
    if (getStorage.read(PrefKey.keyCompanyList) != null) {
      var cList = jsonDecode(getStorage.read(PrefKey.keyCompanyList));
      companyList.clear();
      companyList.value = List<CompanyDTO>.from(cList.map((model) => CompanyDTO.fromJson(model)));
      companyDropdownList.clear();
      for (CompanyDTO c in companyList) {
        companyDropdownList.add(MasterDataDTO(value: c.companyUserId, labelEn: c.companyName));
      }
    }
  }

}
