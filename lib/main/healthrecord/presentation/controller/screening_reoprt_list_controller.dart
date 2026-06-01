// import 'dart:convert';
// import 'dart:io';
// import 'dart:isolate';
// import 'dart:ui';
//
// import 'package:cmed_user_app_flutter/utils/utils.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:share_plus/share_plus.dart';
//
// import '../../../../api/all_url.dart';
// import '../../../../api/api_constant.dart';
// import '../../../../base/base_repositroy.dart';
// import '../../../../basepaginationcontroller/base_pagination_controller.dart';
// import '../../../../env/environment.dart';
// import '../../../../prefkey/pref_key.dart';
// import '../../../../utils/color_util.dart';
// import '../../../../utils/date_utils.dart';
// import '../../../../utils/file_utils.dart';
// import '../../../fileloader/data/image_upload_download_repository.dart';
// import '../../../healthscreening/manual/domain/dto/screening_report_dto.dart';
//
// class ScreeningReportListController extends BasePaginationController {
//   var screeningReportList = [].obs;
//   var screeningTypeList = <ScreeningTypeDTO>[].obs;
//   var screeningReportListForPagination = [].obs;
//   var sortItemIndex = 0.obs;
//   var order = OrderEnum.DESC.name.obs;
//   var _currentFileName = "screening_reports";
//   int fileCount = 0;
//   final IBaseRepository repository;
//   ImageUploadDownloadRepository? uploadDownloadRepository;
//   var isDownload = false.obs;
//   late String _localPath;
//   final ReceivePort _port = ReceivePort();
//
//   DateTime fromDate =
//       CustomDateUtils.getFirstTime(CustomDateUtils.getThisMonthsFirstDate());
//   var toDate = CustomDateUtils.getLastTime(DateTime.now()).obs;
//
//   late int pageNo = 0;
//
//   ScreeningReportListController(
//       {required this.repository, this.uploadDownloadRepository});
//
//   @override
//   void onInit() {
//     super.onInit();
//     parseScreeningTypeList();
//     _bindBackgroundIsolate();
//     FlutterDownloader.registerCallback(downloadCallback, step: 1);
//     _prepare();
//   }
//
//   @override
//   scrollListener() {
//     if (isLoadMore()) {
//       pageNo = pageNo + 1;
//       repository
//           .receiveData(
//         AllUrl.getMeasurementsUrl(
//             selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
//             pageNo,
//             ApiConstant.PAGE_SIZE,
//             fromDate: fromDate.millisecondsSinceEpoch,
//             toDate: toDate.value.millisecondsSinceEpoch,
//             typeCodes: _getTypeCodes(),
//             order: order.value),
//       )
//           .then((value) {
//         screeningReportListForPagination.clear();
//         screeningReportListForPagination.value = value;
//         screeningReportList.addAll(screeningReportListForPagination.value);
//         debugPrint("value:$value");
//       });
//     }
//   }
//
//   String getScreeningReportDownloadLink() {
//     return "${Environment.environment?.baseUrl}${AllUrl.getMeasurementReportFileUrl(selectedUserDTO.value.loggedUserProfile?.userId, getStorage.read(PrefKey.keyAccessToken), fromDate.millisecondsSinceEpoch, toDate.value.millisecondsSinceEpoch, getMeasurementTypeCodes())}";
//   }
//
//   Future<void> _prepare() async {
//     final hasGranted = await FileUtils.checkPermission();
//     if (hasGranted) {
//       await _prepareSaveDir();
//     }
//   }
//
//   Future<void> _prepareSaveDir() async {
//     _localPath = (await FileUtils.findLocalPath())!;
//     final savedDir = Directory(_localPath);
//     final hasExisted = savedDir.existsSync();
//     if (!hasExisted) {
//       await savedDir.create();
//     }
//     getCount();
//   }
//
//   Future<void> _downloadFile() async {
//     isLoading.value = true;
//     await FlutterDownloader.enqueue(
//       url: getScreeningReportDownloadLink(),
//       savedDir: _localPath,
//       requiresStorageNotLow: false,
//       saveInPublicStorage: isDownload.value,
//       fileName: _getFileName(),
//       showNotification: isDownload.value,
//       // show download progress in status bar (for Android)
//       openFileFromNotification: isDownload.value,
//       // click on notification to open downloaded file (for Android)
//     );
//   }
//
//   Future<void> download() async {
//     if (screeningReportList.isEmpty) {
//       Fluttertoast.showToast(
//           msg: 'msg_nothing_to_download'.tr,
//           backgroundColor: CMEDColor.colorRed);
//       return;
//     }
//     Fluttertoast.showToast(msg: 'msg_download_started'.tr);
//     isDownload.value = true;
//     _downloadFile();
//   }
//
//   Future<void> shareFile() async {
//     if (screeningReportList.isEmpty) {
//       Fluttertoast.showToast(
//           msg: 'msg_nothing_to_download'.tr,
//           backgroundColor: CMEDColor.colorRed);
//       return;
//     }
//     isDownload.value = false;
//     _downloadFile();
//   }
//
//   // String _getFileName() {
//   //   _fileName =
//   //       "${'label_screening_report'.tr}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(fromDate.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}-${CustomDateUtils.format(toDate.value.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}_${DateTime.now().millisecondsSinceEpoch}.pdf";
//   //   return _fileName;
//   // }
//
//   void getCount() {
//     var file = File("$_localPath/${_getFileName()}");
//     if (file.existsSync()) {
//       fileCount++;
//       getCount();
//     } else {
//       return;
//     }
//   }
//
//   String _getFileName() {
//     var fileName = "";
//     var n = selectedUserDTO.value.firstName
//         ?.replaceAll("MD", "")
//         .replaceAll("Md", "");
//     var split = n?.split(" ");
//     var name = split?[0];
//     if ((split?.length ?? 0) >= 2 && (split?[1].length ?? 0) <= 4) {
//       name = "${name}_${split?[1]}";
//     }
//     if (fileCount > 0) {
//       fileName = "${(name?.length ?? 0) > 10 ? "scr_rpt_" : "screening_report_"}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(fromDate.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}-${CustomDateUtils.format(toDate.value.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}($fileCount).pdf"
//           .replaceAll('null', '')
//           .replaceAll("__", "_");
//     } else {
//       fileName = "${(name?.length ?? 0) > 10 ? "scr_rpt_" : "screening_report_"}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(fromDate.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}-${CustomDateUtils.format(toDate.value.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}.pdf"
//           .replaceAll('null', '')
//           .replaceAll("__", "_");
//     }
//
//     _currentFileName = fileName;
//
//     return fileName;
//   }
//
//   @pragma('vm:entry-point')
//   static void downloadCallback(
//     String id,
//     int status,
//     int progress,
//   ) {
//     debugPrint(
//       'Callback on background isolate: '
//       'task ($id) is in status ($status) and process ($progress)',
//     );
//
//     IsolateNameServer.lookupPortByName('downloader_send_port')
//         ?.send([id, status, progress]);
//   }
//
//   @override
//   void dispose() {
//     _unbindBackgroundIsolate();
//     super.dispose();
//   }
//
//   void _bindBackgroundIsolate() {
//     final isSuccess = IsolateNameServer.registerPortWithName(
//       _port.sendPort,
//       'downloader_send_port',
//     );
//     if (!isSuccess) {
//       _unbindBackgroundIsolate();
//       _bindBackgroundIsolate();
//       return;
//     }
//     _port.listen((dynamic data) {
//       final taskId = (data as List<dynamic>)[0] as String;
//       final status = data[1];
//       final progress = data[2] as int;
//
//       debugPrint(
//         'Callback on UI isolate: '
//         'task ($taskId) is in status ($status) and process ($progress)',
//       );
//       if (status == DownloadTaskStatus.complete.value && progress == 100) {
//         isLoading.value = false;
//         if (isDownload.value) {
//           if (Platform.isIOS) {
//             Share.shareFiles(['$_localPath/$_currentFileName'],
//                 subject: 'label_save_to_files'.tr);
//           } else {
//             Fluttertoast.showToast(
//                 msg: 'msg_download_complete'.tr,
//                 backgroundColor: CMEDColor.colorGreen,
//                 toastLength: Toast.LENGTH_LONG);
//           }
//           isDownload.value = false;
//         } else {
//           Share.shareFiles(
//             ['$_localPath/$_currentFileName'],
//           );
//         }
//       } else if (status.value == DownloadTaskStatus.failed.value) {
//         isLoading.value = false;
//       }
//     });
//   }
//
//   void _unbindBackgroundIsolate() {
//     IsolateNameServer.removePortNameMapping('downloader_send_port');
//   }
//
//   String getMeasurementTypeCodes() {
//     var measurements =
//         screeningReportList.distinctBy((e) => e.measurementTypeCode).toList();
//     var typesList = measurements
//         .map((e) => e.measurementTypeCode)
//         .toList()
//         .toString()
//         .replaceAll("[", "")
//         .replaceAll("]", "")
//         .replaceAll(" ", "");
//     debugPrint(typesList);
//     return typesList;
//   }
//
//   parseScreeningTypeList() {
//     _loadScreeningReportType().then((value) => {
//           screeningTypeList.clear(),
//           screeningTypeList.value =
//               ScreeningTypeDTO.listFromJson(jsonDecode(value)),
//           getScreeningReports()
//         });
//   }
//
//   Future<String> _loadScreeningReportType() async {
//     return await rootBundle.loadString('assets/json/screening_type_list.json');
//   }
//
//   void getScreeningReports() {
//     if (isLoading.isTrue) return;
//     isLoading.value = true;
//     pageNo = 0;
//     repository
//         .receiveData(
//       AllUrl.getMeasurementsUrl(
//           selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
//           ApiConstant.DEFAULT_PAGE_NUMBER,
//           ApiConstant.PAGE_SIZE,
//           fromDate: fromDate.millisecondsSinceEpoch,
//           toDate: toDate.value.millisecondsSinceEpoch,
//           typeCodes: _getTypeCodes(),
//           order: order.value),
//     )
//         .then((value) {
//       isLoading.value = false;
//       screeningReportList.clear();
//       screeningReportList.value = value;
//       debugPrint("value:$value");
//     });
//   }
//
//   String _getTypeCodes() {
//     var selectedTypes =
//         screeningTypeList.where((e) => e.isSelected == true).toList();
//     var selectedCodes =
//         selectedTypes.map((e) => e.code?.toUpperCase()).toList();
//     var encodedTypeCodes = Uri.encodeQueryComponent(
//             selectedCodes.toString().replaceAll("[", "").replaceAll("]", ""))
//         .replaceAll("+", "");
//     return encodedTypeCodes;
//   }
// }
