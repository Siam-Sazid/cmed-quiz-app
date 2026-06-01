import 'dart:io';
import 'dart:isolate';
import 'dart:ui';

import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../env/environment.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/file_utils.dart';
import '../../data/i_screening_report_base_repository.dart';

class ScreeningReportGmpDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var screeningReportHfa = MeasurementDTO().obs;
  var screeningReportWfa = MeasurementDTO().obs;

  var isDownload = false.obs;
  var isAuto = false.obs;

  late String _localPath;
  var _currentFileName = "screening_reports";
  int fileCount = 0;
  final ReceivePort _port = ReceivePort();

  final IScreeningReportBaseRepository repository;

  ScreeningReportGmpDetailsController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    screeningReportHfa.value = argumentData[0]['screeningReport'];
    screeningReportWfa.value = argumentData[1]['screeningReport'];
    isAuto.value = argumentData[0]['isAuto']?? false;
    debugPrint(screeningReportHfa.value.toString());
    debugPrint(screeningReportWfa.value.toString());
    _bindBackgroundIsolate();
    FlutterDownloader.registerCallback(downloadCallback, step: 1);
    _prepare();
  }

  String getScreeningReportDownloadLink() {
    return "${Environment.environment?.baseUrl}${AllUrl.getMeasurementReportFileUrl(selectedUserDTO.value.loggedUserProfile?.userId, getStorage.read(PrefKey.keyAccessToken), screeningReportHfa.value.measuredAt, screeningReportHfa.value.measuredAt, screeningReportHfa.value.measurementTypeCode?.toUpperCase())}";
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
    if (screeningReportHfa.value.id == null) {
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
    if (screeningReportHfa.value.id == null) {
      Fluttertoast.showToast(
          msg: 'msg_nothing_to_share'.tr, backgroundColor: CMEDColor.colorRed);
      return;
    }
    isDownload.value = false;
    _downloadFile();
  }

  // String _getFileName() {
  //   return "${'label_screening_report'.tr}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(screeningReport.value.measuredAt, format: CustomDateUtils.DD_MM_YYYY)}_${DateTime.now().millisecondsSinceEpoch}.pdf";
  // }

  void getCount() {
    var file = File("$_localPath/${_getFileName()}");
    if (file.existsSync()) {
      fileCount++;
      getCount();
    } else {
      return;
    }
  }

  String _getFileName() {
    var fileName = "";
    var n = selectedUserDTO.value.firstName
        ?.replaceAll("MD", "")
        .replaceAll("Md", "");
    var split = n?.split(" ");
    var name = split?[0];
    if ((split?.length ?? 0) >= 2 && (split?[1].length ?? 0) <= 4) {
      name = "${name}_${split?[1]}";
    }
    if (fileCount > 0) {
      fileName = "${(name?.length ?? 0) > 10 ? "scr_rpt_" : "screening_report_"}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(screeningReportHfa.value.measuredAt, format: CustomDateUtils.DD_MM_YYYY)}($fileCount).pdf"
          .replaceAll('null', '')
          .replaceAll("__", "_");
    } else {
      fileName = "${(name?.length ?? 0) > 10 ? "scr_rpt_" : "screening_report_"}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(screeningReportHfa.value.measuredAt, format: CustomDateUtils.DD_MM_YYYY)}.pdf"
          .replaceAll('null', '')
          .replaceAll("__", "_");
    }

    _currentFileName = fileName;

    return fileName;
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
    String id,
    int status,
    int progress,
  ) {
    print(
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
      final status = data[1];
      final progress = data[2] as int;

      debugPrint(
        'Callback on UI isolate: '
        'task ($taskId) is in status ($status) and process ($progress)',
      );
      // if (status == DownloadTaskStatus.complete.value &&
      //     progress == 100) {
      //   isLoading.value = false;
      //   if (isDownload.value) {
      //     if (Platform.isIOS) {
      //       Share.shareFiles(
      //         ['$_localPath/$_currentFileName'],subject: 'label_save_to_files'.tr
      //       );
      //     } else {
      //       Fluttertoast.showToast(
      //           msg: 'msg_download_complete'.tr,
      //           backgroundColor: CMEDColor.colorGreen,
      //           toastLength: Toast.LENGTH_LONG);
      //     }
      //     isDownload.value = false;
      //     debugPrint("PATH: ${'$_localPath/$_currentFileName'}");
      //   } else {
      //     Share.shareFiles(
      //       ['$_localPath/$_currentFileName'],
      //     );
      //   }
      // } else if (status.value == DownloadTaskStatus.failed.value) {
      //   isLoading.value = false;
      // }
    });
  }

  void _unbindBackgroundIsolate() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
  }
}
