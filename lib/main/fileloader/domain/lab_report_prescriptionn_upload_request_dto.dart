import 'dart:io';

import 'package:cmed_user_app_flutter/utils/file_utils.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';


class LabReportPrescriptionUploadRequestDTO {
  File? file;
  String? doctorName;
  String? name;
  String? reportName;
  String? labName;
  String? fileType;
  int? prescriptionDate;
  int? reportDate;


  LabReportPrescriptionUploadRequestDTO({this.file, this.doctorName, this.reportName, this.labName, this.prescriptionDate,this.reportDate,this.name,this.fileType});

  FormData? getFormData() {
    if (file == null) return null;
    return FormData({"file":MultipartFile(file, filename: FileUtils.getFileNameFromFile(file) ?? 'report_file_${DateTime.now().millisecond}')});
  }

  MultipartFile? getMultipartFile() {
    if (file == null) return null;
    return MultipartFile(file, filename: FileUtils.getFileNameFromFile(file) ?? 'report_file_${DateTime.now().millisecond}');
  }

  String? getName(){
    return FileUtils.getFileNameFromFile(file) ?? 'report_file_${DateTime.now().millisecond}';
  }
}
