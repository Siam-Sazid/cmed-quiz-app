// import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/doctor_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_and%20_lab_report_base_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
// import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_repository.dart';
// import 'package:cmed_user_app_flutter/main/useractivity/domain/dto/user_activity.dart';
// import 'package:cmed_user_app_flutter/utils/date_utils.dart';
// import 'package:cmed_user_app_flutter/utils/utils.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../api/all_url.dart';
// import '../../../../api/api_constant.dart';
// import '../../../../basepaginationcontroller/base_pagination_controller.dart';
// import '../../../../utils/toast_utils.dart';
// import '../../../fileloader/data/image_upload_download_repository.dart';
// import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
// import '../../../telemedicine/data/telemedicine_repository.dart';
// import '../../domain/dto/lab_report_dto.dart';
//
// class PrescriptionListController extends BasePaginationController {
//   var prescriptionList = <PrescriptionAndLabReportBaseDto>[].obs;
//   var filteredPrescriptionList = <PrescriptionAndLabReportBaseDto>[].obs;
//   var prescriptionListForPagination = <PrescriptionAndLabReportBaseDto>[].obs;
//   var doctorList = <DoctorDTO>[].obs;
//   var isUploading = false.obs;
//   var uploadingPercent = 0.0.obs;
//   var sort = OrderEnum.DESC.name.obs;
//   var sortItemIndex = 0.obs;
//  // final IPrescriptionBaseRepository repository;
//   ImageUploadDownloadRepository? uploadDownloadRepository;
//
//   DateTime fromDate = CustomDateUtils.getFirstTime(CustomDateUtils.getThisMonthsFirstDate());
//   DateTime toDate = CustomDateUtils.getLastTime(DateTime.now());
//
//   late int pageNo= 0;
//
//   PrescriptionListController(
//       {required this.repository, this.uploadDownloadRepository});
//
//   @override
//   void onInit() {
//     super.onInit();
//     getPrescriptions(
//         fromDate: fromDate.millisecondsSinceEpoch,
//         toDate: toDate.millisecondsSinceEpoch);
//   }
//
//   getPrescriptions({fromDate, toDate}) {
//     if (isLoading.isTrue) return;
//     isLoading.value = true;
//     repository.receivePrescriptionAndLabReports(AllUrl.getPrescriptionListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate, sort: sort.value), AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, PRESCRIPTION, fromDate: fromDate, toDate: toDate, sort: sort.value)).then((value){
//       debugPrint("value:$value");
//       isLoading.value = false;
//       if (value != null) {
//         prescriptionList.clear();
//         var list = getSortedList(value as List<PrescriptionAndLabReportBaseDto>);
//         prescriptionList.value = list;
//         setDoctorList(list);
//         filteredPrescriptionList.value = getFilteredList(prescriptionList.value);
//       }
//     });
//   }
//
//   @override
//   scrollListener() {
//    if(isLoadMore()){
//      pageNo = pageNo +1;
//      repository.receivePrescriptionAndLabReports(AllUrl.getPrescriptionListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0,pageNo, ApiConstant.PAGE_SIZE,
//          fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch, sort: sort.value),
//          AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, pageNo, ApiConstant.PAGE_SIZE,
//              PRESCRIPTION, fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch, sort: sort.value)).then((value){
//        debugPrint("value:$value");
//        if (value != null) {
//          prescriptionListForPagination.clear();
//          prescriptionListForPagination.value = getSortedList(value as List<PrescriptionAndLabReportBaseDto>);
//          prescriptionList.addAll(prescriptionListForPagination);
//          setDoctorList(prescriptionList.value);
//          filteredPrescriptionList.addAll(getFilteredList(prescriptionListForPagination.value));
//        }
//      });
//    }
//   }
//
//
//   void uploadFile(LabReportPrescriptionUploadRequestDTO data) {
//     if (isUploading.value) return;
//     sendUserActivity();
//     isUploading.value = true;
//     uploadingPercent.value = 0.0;
//     String url = AllUrl.uploadPrescriptionUrl(selectedUserDTO.value.loggedUserProfile?.userId, name:  Uri.encodeQueryComponent(data.getName()!), prescriptionDate: data.prescriptionDate, doctorName: Uri.encodeQueryComponent(data.doctorName??""));
//
//     uploadDownloadRepository?.uploadWithProgress(
//         url,
//         data.getFormData(), progress: (percent) {
//       uploadingPercent.value = percent;
//       debugPrint("percent:$percent");
//     }).then((value) {
//       debugPrint("value: $value");
//       if (value != null) {
//         try {
//           LabReportDTO response = LabReportDTO.fromJson(value);
//           List<PrescriptionAndLabReportBaseDto> list = [];
//           list.add(response);
//           list.addAll(prescriptionList);
//           prescriptionList.value = list;
//           setDoctorList(list);
//           applyFilter();
//         } catch (e) {
//           CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
//           debugPrint("e:$e");
//         }
//       } else {
//         CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
//       }
//       isUploading.value = false;
//     });
//   }
//
//   List<DoctorDTO> getDoctorsList(List<PrescriptionAndLabReportBaseDto> list) {
//     var doctors = list.where((element) => element.getDoctorName(element) != 'N/A').distinctBy((e) => e.getDoctorName(e)).map((e) => DoctorDTO(1, e.getDoctorName(e), '', 0, 0, '')).toList();
//     doctors.sort((a, b) => a.name!.compareTo(b.name ?? ''));
//     return doctors;
//   }
//
//   void applyFilter() {
//     filteredPrescriptionList.value = getFilteredList(prescriptionList);
//   }
//
//   List<PrescriptionAndLabReportBaseDto> getFilteredList(List<PrescriptionAndLabReportBaseDto> list) {
//     if(doctorList.where((p0) => p0.isSelected ?? false).isEmpty) return list;
//     return list.where((p) => doctorList.where((p0) => p0.isSelected ?? false).map((element) => element.name).contains(p.getDoctorName(p))).toList();
//   }
//
//   List<PrescriptionAndLabReportBaseDto> getSortedList(List<PrescriptionAndLabReportBaseDto> list) {
//     list.sort((a, b) => DateTime.fromMillisecondsSinceEpoch(a.createdAt ?? -1).compareTo(DateTime.fromMillisecondsSinceEpoch(b.createdAt ?? -1)));
//     if(sort.value == OrderEnum.DESC.name) {
//       return list.reversed.toList();
//     } else{
//       return list;
//     }
//   }
//
//   void setDoctorList(List<PrescriptionAndLabReportBaseDto> list) {
//     var selectedDoctors = doctorList.where((e) => e.isSelected ?? false).toList();
//
//     if(doctorList.isEmpty) {
//       doctorList.value = getDoctorsList(list).map((e) => DoctorDTO(e.id, e.name, e.facilityName, e.userId, e.createdAt, e.uuid, isSelected: true)).toList();
//     } else if(doctorList.length == selectedDoctors.length) {
//       doctorList.addAll(getDoctorsList(list).where((element) => !doctorList.map((e) => e.name).contains(element.name)).map((e) => DoctorDTO(e.id, e.name, e.facilityName, e.userId, e.createdAt, e.uuid, isSelected: true)));
//     } else {
//       doctorList.addAll(getDoctorsList(list).where((element) => !doctorList.map((e) => e.name).contains(element.name)));
//     }
//     doctorList.value = doctorList.value.where((element) => prescriptionList.map((e) => e.getDoctorName(e)).contains(element.name)).where((element) => element.name?.isNotEmpty == true).toList();
//   }
//
//   sendUserActivity() {
//     Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
//       if (value != null) {
//         Get.find<UserActivityRepository>().sendData(
//             AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
//             UserActivity(
//                 appUserId: loggedUserDTO?.id,
//                 memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
//                 companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
//                 isUsedApp: true,
//                 platform: Utils.getPlatformName()
//             ).toJson()
//         ),
//       }
//     });
//   }
//
// }
