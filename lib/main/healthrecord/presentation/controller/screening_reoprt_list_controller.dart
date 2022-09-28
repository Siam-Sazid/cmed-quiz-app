import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../basepaginationcontroller/base_pagination_controller.dart';
import '../../../../env/environment.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/file_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../../healthscreening/domain/dto/screening_report_dto.dart';
import '../../domain/dto/measurement_dto.dart';

class ScreeningReportListController extends BasePaginationController {
  var screeningReportList = [].obs;
  var screeningTypeList = <ScreeningTypeDTO>[].obs;
  var screeningReportListForPagination = [].obs;
  var sortItemIndex = 0.obs;
  var order = OrderEnum.DESC.name.obs;
  final IBaseRepository repository;
  ImageUploadDownloadRepository? uploadDownloadRepository;
  var isDownload = false.obs;
  late String _localPath;
  String _fileName = "";
  final ReceivePort _port = ReceivePort();

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  late int pageNo = 0;

  ScreeningReportListController(
      {required this.repository, this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    parseScreeningTypeList();
    getScreeningReports(
        fromDate: fromDate.millisecondsSinceEpoch,
        toDate: toDate.millisecondsSinceEpoch);

    _bindBackgroundIsolate();
    FlutterDownloader.registerCallback(downloadCallback, step: 1);
    _prepare();
  }

  getScreeningReports({int? fromDate, int?toDate, order = ApiConstant.DESC}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    pageNo = 0;
    repository
        .receiveData(AllUrl.getMeasurementsUrl(
            selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
            ApiConstant.DEFAULT_PAGE_NUMBER,
            ApiConstant.PAGE_SIZE,
            fromDate: fromDate,
            toDate: toDate,
            order: order))
        .then((value) {
      isLoading.value = false;
      var m = (value as List<MeasurementDTO>)
          .where((element) =>
              element.measurementTypeCode?.toUpperCase() ==
                  MeasurementType.BMI.name.toUpperCase() ||
              element.measurementTypeCode?.toUpperCase() ==
                  MeasurementType.TEMP.name.toUpperCase() ||
              element.measurementTypeCode?.toUpperCase() ==
                  MeasurementType.BP.name.toUpperCase() ||
              element.measurementTypeCode?.toUpperCase() ==
                  MeasurementType.SpO2.name.toUpperCase() ||
              element.measurementTypeCode?.toUpperCase() ==
                  MeasurementType.BLOOD_SUGAR.name.toUpperCase() ||
              element.measurementTypeCode?.toUpperCase() ==
                  MeasurementType.PULSE_RATE.name.toUpperCase())
          .toList();
      screeningReportList.clear();
      screeningReportList.value = m;
      debugPrint("value:$value");
    });
  }

  @override
  scrollListener() {
    if (isLoadMore()) {
      pageNo = pageNo + 1;
      repository
          .receiveData(AllUrl.getMeasurementsUrl(
              selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
              pageNo,
              ApiConstant.PAGE_SIZE,
              fromDate: fromDate.millisecondsSinceEpoch,
              toDate: toDate.millisecondsSinceEpoch, order: order.value))
          .then((value) {
        isLoading.value = false;
        var m = (value as List<MeasurementDTO>)
            .where((element) =>
                element.measurementTypeCode?.toUpperCase() ==
                    MeasurementType.BMI.name.toUpperCase() ||
                element.measurementTypeCode?.toUpperCase() ==
                    MeasurementType.TEMP.name.toUpperCase() ||
                element.measurementTypeCode?.toUpperCase() ==
                    MeasurementType.BP.name.toUpperCase() ||
                element.measurementTypeCode?.toUpperCase() ==
                    MeasurementType.SpO2.name.toUpperCase() ||
                element.measurementTypeCode?.toUpperCase() ==
                    MeasurementType.BLOOD_SUGAR.name.toUpperCase() ||
                element.measurementTypeCode?.toUpperCase() ==
                    MeasurementType.PULSE_RATE.name.toUpperCase())
            .toList();
        screeningReportListForPagination.clear();
        screeningReportListForPagination.value = m;
        screeningReportList.addAll(screeningReportListForPagination.value);
        debugPrint("value:$value");
      });
    }
  }

  String getScreeningReportDownloadLink() {
    return "${Environment.environment?.baseUrl}${AllUrl.getMeasurementReportFileUrl(selectedUserDTO.value.loggedUserProfile?.userId, getStorage.read(PrefKey.keyAccessToken), fromDate.millisecondsSinceEpoch, toDate.millisecondsSinceEpoch, getMeasurementTypeCodes())}";
  }

  Future<void> _prepare() async {
    final hasGranted = await FileUtils.checkPermission();
    if (hasGranted) {
      await _prepareSaveDir();
    }
  }

  Future<void> _prepareSaveDir() async {
    _localPath = (await FileUtils.findLocalPath())!;
    final savedDir = Directory(_localPath);
    final hasExisted = savedDir.existsSync();
    if (!hasExisted) {
      await savedDir.create();
    }
  }

  Future<void> _downloadFile() async {
    isLoading.value = true;
    await FlutterDownloader.enqueue(
      url: getScreeningReportDownloadLink(),
      savedDir: _localPath,
      requiresStorageNotLow: false,
      saveInPublicStorage: isDownload.value,
      fileName: _getFileName(),
      showNotification: isDownload.value,
      // show download progress in status bar (for Android)
      openFileFromNotification: isDownload.value,
      // click on notification to open downloaded file (for Android)
    );
  }

  Future<void> download() async {
    if (screeningReportList.isEmpty) {
      Fluttertoast.showToast(
          msg: 'msg_nothing_to_download'.tr,
          backgroundColor: CMEDColor.colorRed);
      return;
    }
    Fluttertoast.showToast(msg: 'msg_download_started'.tr);
    isDownload.value = true;
    _downloadFile();
  }

  Future<void> shareFile() async {
    if (screeningReportList.isEmpty) {
      Fluttertoast.showToast(
          msg: 'msg_nothing_to_download'.tr,
          backgroundColor: CMEDColor.colorRed);
      return;
    }
    isDownload.value = false;
    _downloadFile();
  }

  String _getFileName() {
    _fileName =
        "${'label_screening_report'.tr}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(fromDate.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}-${CustomDateUtils.format(toDate.millisecondsSinceEpoch, format: CustomDateUtils.DD_MM_YYYY)}_${DateTime.now().millisecondsSinceEpoch}.pdf";
    return _fileName;
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
    String id,
    DownloadTaskStatus status,
    int progress,
  ) {
    debugPrint(
      'Callback on background isolate: '
      'task ($id) is in status ($status) and process ($progress)',
    );

    IsolateNameServer.lookupPortByName('downloader_send_port')
        ?.send([id, status, progress]);
  }

  @override
  void dispose() {
    _unbindBackgroundIsolate();
    super.dispose();
  }

  void _bindBackgroundIsolate() {
    final isSuccess = IsolateNameServer.registerPortWithName(
      _port.sendPort,
      'downloader_send_port',
    );
    if (!isSuccess) {
      _unbindBackgroundIsolate();
      _bindBackgroundIsolate();
      return;
    }
    _port.listen((dynamic data) {
      final taskId = (data as List<dynamic>)[0] as String;
      final status = data[1] as DownloadTaskStatus;
      final progress = data[2] as int;

      debugPrint(
        'Callback on UI isolate: '
        'task ($taskId) is in status ($status) and process ($progress)',
      );
      if (status.value == DownloadTaskStatus.complete.value &&
          progress == 100) {
        isLoading.value = false;
        if (isDownload.value) {
          Fluttertoast.showToast(
              msg: 'msg_download_complete'.tr,
              backgroundColor: CMEDColor.colorGreen,
              toastLength: Toast.LENGTH_LONG);
          isDownload.value = false;
        } else {
          Share.shareFiles(
            ['$_localPath/$_fileName'],
          );
        }
      } else if (status.value == DownloadTaskStatus.failed.value) {
        isLoading.value = false;
      }
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }

  String getMeasurementTypeCodes() {
    var measurements =
        screeningReportList.distinctBy((e) => e.measurementTypeCode).toList();
    var typesList = measurements
        .map((e) => e.measurementTypeCode)
        .toList()
        .toString()
        .replaceAll("[", "")
        .replaceAll("]", "")
        .replaceAll(" ", "");
    debugPrint(typesList);
    return typesList;
  }

  parseScreeningTypeList() {
    _loadScreeningReportType().then((value) => {
          screeningTypeList.clear(),
          screeningTypeList.value =
              ScreeningTypeDTO.listFromJson(jsonDecode(value)),
        });
  }

  Future<String> _loadScreeningReportType() async {
    return await rootBundle.loadString('assets/json/screening_type_list.json');
  }

  void filterScreeningReports() {
    var selectedTypes =
        screeningTypeList.where((e) => e.isSelected == true).toList();
    var selectedCodes =
        selectedTypes.map((e) => e.code?.toUpperCase()).toList();
    debugPrint(selectedCodes.toString());

    if (isLoading.isTrue) return;
    isLoading.value = true;
    pageNo = 0;
    repository
        .receiveData(
      AllUrl.getLastMeasurementsUrl(
          selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
          ApiConstant.DEFAULT_PAGE_NUMBER,
          ApiConstant.PAGE_SIZE,
          fromDate: fromDate.millisecondsSinceEpoch,
          toDate: toDate.millisecondsSinceEpoch),
    ).then((value) {
      isLoading.value = false;
      var m = (value as List<MeasurementDTO>)
          .where((element) => selectedCodes
              .contains(element.measurementTypeCode?.toUpperCase()))
          .toList();
      screeningReportList.clear();
      screeningReportList.value = m;
      debugPrint("value:$value");
    });
  }
}
