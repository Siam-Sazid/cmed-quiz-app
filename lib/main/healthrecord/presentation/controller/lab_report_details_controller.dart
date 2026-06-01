import 'dart:convert';
import 'dart:io' as io;
import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_lab_report_base_64_response_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:file/file.dart';
import 'package:file/local.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/file_utils.dart';
import '../../data/i_lab_report_base_repository.dart';
import '../../domain/dto/lab_report_dto.dart';

class LabReportDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var labReport = LabReportDTO().obs;
  var title = 'label_lab_report'.tr.obs;
  var fileUri = ''.obs;
  var isImagePreviewAvailable = false.obs;
  var isPDFPreviewAvailable = false.obs;

  final ILabReportBaseRepository repository;

  LabReportDetailsController({required this.repository});

  @override
  void onInit() {
    var prescriptionLabReport = argumentData[0][LAB_REPORT];
    // if ((prescriptionLabReport as LabReportDTO).fileType == PRESCRIPTION) {
    //   title.value = 'label_prescription'.tr;
    // }
    labReport.value = prescriptionLabReport;
    getLabReportFile((labReport.value).id);
    debugPrint(labReport.value.toString());
    super.onInit();
  }

  void getLabReportFile(int? labReportId) {
    if (isLoading.isTrue || labReportId == null) return;
    isLoading.value = true;
    repository.receiveLabReportFile(AllUrl.getLabReportInBase64Url(labReportId)).then((value) {
      if(value == null) {
        isImagePreviewAvailable.value = false;
        isPDFPreviewAvailable.value = false;
        isLoading.value = false;
        return;
      }
      writeFile(value);
      debugPrint("request complete");
    });
  }

  Future<void> writeFile(value) async {
   // var contentBytes = const Base64Decoder().convert((base64.normalize((value as GetLabReportBase64ResponseDTO).content!)));
    const FileSystem fs = LocalFileSystem();
    final Directory tmp = await fs.systemTempDirectory.createTemp('example_');
    var fileExtension =
        labReport.value.fileLink?.replaceAll(RegExp('.*\\.'), '');
    final File outputFile = tmp.childFile("${_getFileName()}$fileExtension");
   // await outputFile.writeAsBytes(contentBytes);
    fileUri.value = outputFile.path;
    isImagePreviewAvailable.value = false;
    isPDFPreviewAvailable.value = false;
    if (fileExtension?.toLowerCase() == "png" ||
        fileExtension?.toLowerCase() == "jpg" ||
        fileExtension?.toLowerCase() == "jpeg" ||
        fileExtension?.toLowerCase() == "gif" ||
        fileExtension?.toLowerCase() == "webp" ||
        fileExtension?.toLowerCase() == "bmp" ||
        fileExtension?.toLowerCase() == "wbmp") {
      isImagePreviewAvailable.value = true;
    } else if (fileExtension?.toLowerCase() == "pdf") {
      isPDFPreviewAvailable.value = true;
    }
    isLoading.value = false;
    debugPrint(outputFile.path);
  }

  Future<void> downloadFile() async {
    var isPermissionGranted = await FileUtils.checkPermission();
    if(!isPermissionGranted) {
      return;
    }
    Fluttertoast.showToast(msg: 'msg_download_started'.tr);
    final String? path = await FileUtils.findLocalPath();
    var fileExtension = labReport.value.fileLink?.replaceAll(RegExp('.*\\.'), '');
    var fullPath = "$path/${_getFileName()}$fileExtension";
    var isExistingFile = await io.File(fullPath).exists();
    if(isExistingFile) {
      io.File(fullPath).delete();
    }
    var file = io.File(fullPath);
    try {
      var bytes = await io.File(fileUri.value).readAsBytes();
      await file.writeAsBytes(bytes);
      if (Platform.isIOS) {
        Share.shareFiles([(fileUri.value)], subject: 'label_save_to_files'.tr);
      } else {
        Fluttertoast.showToast(
            msg: 'msg_download_complete'.tr,
            backgroundColor: CMEDColor.colorGreen,
            toastLength: Toast.LENGTH_LONG);
      }
    } catch (e) {
      debugPrint("$e");
    }
  }

  void share() {
    Share.shareFiles(
      [(fileUri.value)],
    );
  }

  String _getFileName() {
    var split = loggedUserDTO?.firstName?.split(" ");
    var name = split?[0];
    if((split?.length??0)  >= 2) {
      name = "${name}_${split?[1]}";
    }
    return "$name-${labReport.value.labName?.replaceAll("/", "-")}-${labReport.value.reportName?.replaceAll("/", "-")}-${CustomDateUtils.format(labReport.value.createdAt, format: CustomDateUtils.DD_MM_YYYY).replaceAll(" ", "_ ")}."
        .replaceAll('null', '')
        .replaceAll("__", "_");
  }
}
