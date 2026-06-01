// import 'dart:io';
//
// import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_lab_report_base_64_response_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_lab_report_response_dto.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_connect/connect.dart';
//
// class LabReportDataProvider extends ILabReportRemoteDataProvider {
//   @override
//   void onInit() {
//     super.onInit();
//     initDecoder((data) => GetLabReportResponseDTO.fromJson(data));
//   }
//
//   @override
//   Future<Response<GetLabReportResponseDTO?>?> receiveData(String path) {
//     initDecoder((data) => GetLabReportResponseDTO.fromJson(data));
//     return getDataWithAuthorization<GetLabReportResponseDTO?>(path);
//   }
//
//   @override
//   Future sendData( String param,data ) {
//     throw UnimplementedError();
//   }
//
//   @override
//   // Future<Response<GetLabReportBase64ResponseDTO?>?> receiveLabReportFile(String path) {
//   //   initDecoder((data) => GetLabReportBase64ResponseDTO.fromJson(data));
//   //   return getDataWithAuthorization<GetLabReportBase64ResponseDTO?>(path);
//   // }
// }
