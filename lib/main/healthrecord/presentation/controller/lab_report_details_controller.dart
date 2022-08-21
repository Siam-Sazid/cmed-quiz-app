import 'dart:convert';

import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_lab_report_base_64_response_dto.dart';
import 'package:file/file.dart';
import 'package:file/local.dart';
import 'package:file/memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../data/i_lab_report_base_repository.dart';
import '../../domain/dto/lab_report_dto.dart';

class LabReportDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var labReport = LabReportDTO().obs;

  final ILabReportBaseRepository repository;

  LabReportDetailsController({required this.repository});

  @override
  void onInit() {
    var labReport = argumentData[0][LAB_REPORT];
    getLabReportFile((labReport as LabReportDTO).id);
    print(labReport);
    super.onInit();
  }

  void getLabReportFile(int? labReportId) {
    if (isLoading.isTrue || labReportId == null) return;
    isLoading.value = true;
    repository.receiveLabReportFile(AllUrl.getLabReportInBase64Url(labReportId)).then((value) {
      isLoading.value = false;
      writeFile(value);
      debugPrint("request complete");
    });
  }

  Future<void> writeFile(value) async {
    var contentBytes = const Base64Decoder().convert((value as GetLabReportBase64ResponseDTO).content!);
    final FileSystem fs = MemoryFileSystem();
    final Directory tmp = await fs.systemTempDirectory.createTemp('example_');
    final File outputFile = tmp.childFile(labReport.value.fileLink?.replaceAll("from", "replace") ?? '');
    await outputFile.writeAsBytes(contentBytes);
    debugPrint(outputFile.path);
  }
}