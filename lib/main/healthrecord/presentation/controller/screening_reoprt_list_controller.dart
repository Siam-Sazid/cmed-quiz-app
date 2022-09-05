import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../utils/date_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../domain/dto/measurement_dto.dart';

class ScreeningReportListController extends IBaseController {
  var screeningReportList = [].obs;
  final IBaseRepository repository;
  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  ScreeningReportListController({required this.repository,this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getScreeningReports(fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch);
  }

  getScreeningReports({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getLastMeasurementsUrl(selectedUserDTO?.loggedUserProfile?.userId??0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate)).then((value) {
      isLoading.value = false;
      var m = (value as List<MeasurementDTO>)
          .where((element) =>
      element.measurementTypeCode == MeasurementType.BMI.name ||
          element.measurementTypeCode == MeasurementType.TEMP.name ||
          element.measurementTypeCode == MeasurementType.BP.name ||
          element.measurementTypeCode == MeasurementType.SpO2.name ||
          element.measurementTypeCode == MeasurementType.BLOOD_SUGAR.name ||
          element.measurementTypeCode == MeasurementType.PULSE_RATE.name)
          .toList();
      screeningReportList.clear();
      screeningReportList.value = m;
      debugPrint("value:$value");
    });
  }
}
