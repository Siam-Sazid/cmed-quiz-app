import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_test_dto.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_repository.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/dto/user_activity.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../basepaginationcontroller/base_pagination_controller.dart';
import '../../../../utils/date_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';

class LabReportListController extends BasePaginationController {
  var labReportList = <LabReportDTO>[].obs;
  var labReportListForPagination =<LabReportDTO>[].obs;
  var filteredLabReportList = <LabReportDTO>[].obs;
  var labTestList = <LabTestDTO>[].obs;
  var isUploading = false.obs;  
  var sort = OrderEnum.DESC.name.obs;
  var sortItemIndex = 0.obs;
  var uploadingPercent = 0.0.obs;
  final IBaseRepository repository;
  LabReportDTO? labReportDTO;
  late int pageNo= 0;

  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime fromDate = CustomDateUtils.getFirstTime(CustomDateUtils.getThisMonthsFirstDate());
  DateTime toDate = CustomDateUtils.getLastTime(DateTime.now());

  LabReportListController({required this.repository, this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getLabReports(fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch);
  }

  getLabReports({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository
        .receiveData(AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, LAB_REPORT, fromDate: fromDate, toDate: toDate, sort: sort.value))
        .then((value) {
      isLoading.value = false;
      labReportList.clear();
      var list = getSortedList(value);
      labReportList.value = list;
      setLabTestList(list);
      filteredLabReportList.value = getFilteredList(list);
    });
  }

  @override
  scrollListener() {
    if (isLoadMore()) {
      pageNo = pageNo +1;
      repository.receiveData(AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, pageNo, ApiConstant.PAGE_SIZE, LAB_REPORT, fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch, sort: sort.value))
          .then((value) {
        labReportListForPagination.clear();
        labReportListForPagination.value = getSortedList(value);
        labReportList.addAll(labReportListForPagination);
        setLabTestList(labReportList);
        filteredLabReportList.addAll(getFilteredList(labReportListForPagination));
        debugPrint("value:$value");

      });

    }
  }

  void uploadFile(LabReportPrescriptionUploadRequestDTO data) {
    if (isUploading.value) return;
    sendUserActivity();
    isUploading.value = true;
    uploadingPercent.value = 0.0;
    String url = AllUrl.uploadLabReportUrl(selectedUserDTO.value.loggedUserProfile?.userId, name:  Uri.encodeQueryComponent(data.getName()!), reportDate: data.reportDate, reportName: Uri.encodeQueryComponent(data.reportName??""), labName:  Uri.encodeQueryComponent(data.labName??''));
    uploadDownloadRepository?.uploadWithProgress(
       url,
        data.getFormData(), progress: (percent) {
        uploadingPercent.value = percent;
      debugPrint("percent:$percent");
    }).then((value) {
      debugPrint("value: $value");
      if (value != null) {
        try {
          LabReportDTO response = LabReportDTO.fromJson(value);
          List<LabReportDTO> list = [];
          list.add(response);
          list.addAll(labReportList);
          labReportList.value = list;
          setLabTestList(labReportList);
          applyFilter();
        } catch (e) {
          CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
          debugPrint("e:$e");
        }
      }else {
        CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
      }
      isUploading.value = false;
    });
  }


  List<LabTestDTO> getLabTestList(List<LabReportDTO> list) {
    var labTests = list.where((element) => element.reportName != 'N/A').distinctBy((e) => e.reportName ??  'N/A').map((e) => LabTestDTO(1, e.reportName, e.createdAt, e.uuid)).toList();
    labTests.sort((a, b) => (a.name ?? "").compareTo(b.name ?? ''));
    return labTests;
  }

  void applyFilter() {
    filteredLabReportList.value = getFilteredList(labReportList);
  }

  List<LabReportDTO> getFilteredList(List<LabReportDTO> list) {
    if(labTestList.where((p0) => p0.isSelected ?? false).isEmpty) return list;
    return list.where((p) => labTestList.where((p0) => p0.isSelected ?? false).map((element) => element.name).contains(p.reportName)).toList();
  }

  List<LabReportDTO> getSortedList(List<LabReportDTO> list) {
    list.sort((a, b) => DateTime.fromMillisecondsSinceEpoch(a.createdAt ?? -1).compareTo(DateTime.fromMillisecondsSinceEpoch(b.createdAt ?? -1)));
    if(sort.value == OrderEnum.DESC.name) {
      return list.reversed.toList();
    } else{
      return list;
    }
  }

  void setLabTestList(List<LabReportDTO> list) {
    var selectedLabTest = labTestList.where((e) => e.isSelected ?? false).toList();

    if(labTestList.isEmpty) {
      labTestList.value = getLabTestList(list).map((e) => LabTestDTO(1, e.name, e.createdAt, e.uuid, isSelected: true)).toList();
    } else if(labTestList.length == selectedLabTest.length) {
      labTestList.addAll(getLabTestList(list).where((element) => !labTestList.map((e) => e.name).contains(element.name)).map((e) => LabTestDTO(1, e.name, e.createdAt, e.uuid, isSelected: true)));
    } else {
      labTestList.addAll(getLabTestList(list).where((element) => !labTestList.map((e) => e.name).contains(element.name)));
    }
    labTestList.value = labTestList.value.where((element) => labReportList.map((e) => e.reportName).contains(element.name)).where((element) => element.name?.isNotEmpty == true).toList();
  }

  sendUserActivity() {
    Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
      if (value != null) {
        Get.find<UserActivityRepository>().sendData(
            AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
            UserActivity(
                appUserId: loggedUserDTO?.id,
                memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
                companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
                isUsedApp: true,
                platform: Utils.getPlatformName()
            ).toJson()
        ),
      }
    });
  }

}
