import 'dart:convert';

import 'package:get/get.dart';

import '../../../../appinfo/app_info.dart';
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
  var selectedCompany = MasterDataDTO().obs;
  var companyList = <CompanyDTO>[].obs;

  var appVersionCode = '2.0.0'.obs;


  SettingsController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getSelectedCompany();
    getCompanyList();
    AppInfo.getVersionNumber().then((value) => {
      appVersionCode.value = value,
    });
  }

  getCompanyList() {
    if (getStorage.read(PrefKey.keyCompanyList) != null) {
      var cList = jsonDecode(getStorage.read(PrefKey.keyCompanyList));
      companyList.clear();
      companyList.value = List<CompanyDTO>.from(cList.map((model) => CompanyDTO.fromJson(model)));
      companyDropdownList.clear();
      for (CompanyDTO c in companyList) {
        companyDropdownList.add(MasterDataDTO(value: c.companyUserId, labelEn: c.companyName, labelBn: c.companyName));
      }
    }
  }

  getSelectedCompany(){
    if (getStorage.read(PrefKey.keySavedCompanyDTO) != null) {
      CompanyDTO companyDTO = CompanyDTO.fromJson(getStorage.read(PrefKey.keySavedCompanyDTO));
      selectedCompany.value = MasterDataDTO(labelEn: companyDTO.companyName,value: companyDTO.companyUserId);
      getStorage.listenKey(PrefKey.keySavedCompanyDTO, (value) {
         companyDTO =  CompanyDTO.fromJson(value);
        selectedCompany.value = MasterDataDTO(labelEn: companyDTO.companyName,value: companyDTO.companyUserId);
      });
    }
  }

}
