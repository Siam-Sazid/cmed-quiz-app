// import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_remote_data_provider.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_lab_report_response_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_and%20_lab_report_base_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../auth/login/domain/dto/user_dto.dart';
// import '../domain/dto/get_prescription_response_dto.dart';
// import 'i_prescription_base_repository.dart';
//
// class PrescriptionRepository implements IPrescriptionBaseRepository {
//   final IPrescriptionRemoteDataProvider provider;
//   final ILabReportRemoteDataProvider labReportProvider;
//
//   PrescriptionRepository(this.provider, this.labReportProvider);
//
//   @override
//   Future<List<PrescriptionDTO>?> receiveData(String param) async {
//     try {
//       Response<GetPrescriptionResponseDTO?>? response =
//           await provider.receiveData(param);
//       if (response == null) return null;
//       if (response.status.hasError) {
//         return null;
//       } else {
//         return response.body?.data;
//       }
//     } catch (e) {
//       debugPrint("$e");
//       return null;
//     }
//   }
//
//   @override
//   Future<LoggedUserDTO> sendData(String param, dynamic data) async {
//     // final response = await provider.receiveData(param);
//     // if (response?.status.hasError) {
//     //   return Future.error(response?.statusText!);
//     // } else {
//     //   return response?.body;
//     // }
//     throw UnimplementedError();
//   }
//
//   @override
//   Future<dynamic> receivePrescriptionFile(String param) async {
//     try {
//       var response = await provider.receivePrescriptionFile(param);
//       if (response == null) return null;
//       if (response.status.hasError) {
//         return null;
//       } else {
//         return response.body?.data;
//       }
//     } catch (e) {
//       debugPrint("$e");
//       return null;
//     }
//   }
//
//   @override
//   Future receivePrescriptionAndLabReports(
//       String prescriptionPath, String labReportPath) async {
//     List<PrescriptionDTO>? prescriptionList;
//     List<LabReportDTO>? labReportList;
//     try {
//       Response<GetPrescriptionResponseDTO?>? prescriptionResponse = await provider.receiveData(prescriptionPath);
//       debugPrint("LAB_REPORT_SIZE: ${prescriptionResponse?.body?.data?.length}");
//       Response<GetLabReportResponseDTO?>? response = await labReportProvider.receiveData(labReportPath);
//       debugPrint("LAB_REPORT_SIZE: ${response?.body?.data?.length}");
//       if (prescriptionResponse != null &&
//           prescriptionResponse.status.hasError) {
//         prescriptionList?.clear();
//       } else {
//         prescriptionList = prescriptionResponse?.body?.data;
//       }
//       if (response != null && response.status.hasError) {
//         labReportList?.clear();
//       } else {
//         labReportList = response?.body?.data;
//       }
//     } catch (e) {
//       debugPrint("$e");
//       prescriptionList?.clear();
//       labReportList?.clear();
//     }
//     var mappedPrescriptionBaseList = prescriptionList?.map<PrescriptionAndLabReportBaseDto>((e) => e).toList() ?? <PrescriptionAndLabReportBaseDto>[];
//     var mappedLabReportBaseList = labReportList?.map<PrescriptionAndLabReportBaseDto>((e) => e).toList() ?? <PrescriptionAndLabReportBaseDto>[];
//
//     var mergedList = (mappedPrescriptionBaseList + mappedLabReportBaseList);
//
//     return mergedList.toList();
//   }
// }
