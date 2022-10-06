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

class ScreeningReportDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var screeningReport = MeasurementDTO().obs;

  var isDownload = false.obs;

  late String _localPath;
  String _fileName = "";
  final ReceivePort _port = ReceivePort();

  final IScreeningReportBaseRepository repository;

  ScreeningReportDetailsController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    screeningReport.value = argumentData[0]['screeningReport'];
    debugPrint(screeningReport.value.toString());
    _fileName = _getFileName();
    _bindBackgroundIsolate();
    FlutterDownloader.registerCallback(downloadCallback, step: 1);
    _prepare();
  }

  String getScreeningReportDownloadLink() {
    return "${Environment.environment?.baseUrl}${AllUrl.getMeasurementReportFileUrl(selectedUserDTO.value.loggedUserProfile?.userId, getStorage.read(PrefKey.keyAccessToken), screeningReport.value.measuredAt, screeningReport.value.measuredAt, screeningReport.value.measurementTypeCode?.toUpperCase())}";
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
      fileName: _fileName,
      showNotification: isDownload.value,
      // show download progress in status bar (for Android)
      openFileFromNotification: isDownload.value,
      // click on notification to open downloaded file (for Android)
    );
  }

  Future<void> download() async {
    if (screeningReport.value.id == null) {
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
    if (screeningReport.value.id == null) {
      Fluttertoast.showToast(
          msg: 'msg_nothing_to_share'.tr, backgroundColor: CMEDColor.colorRed);
      return;
    }
    isDownload.value = false;
    _downloadFile();
  }

  String _getFileName() {
    return "${'label_screening_report'.tr}-${selectedUserDTO.value.firstName}-${CustomDateUtils.format(screeningReport.value.measuredAt, format: CustomDateUtils.DD_MM_YYYY)}_${DateTime.now().millisecondsSinceEpoch}.pdf";
  }

  @pragma('vm:entry-point')
  static void downloadCallback(
    String id,
    DownloadTaskStatus status,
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
          if (Platform.isIOS) {
            Share.shareFiles(
              ['$_localPath/$_fileName'],subject: 'label_save_to_files'.tr
            );
          } else {
            Fluttertoast.showToast(
                msg: 'msg_download_complete'.tr,
                backgroundColor: CMEDColor.colorGreen,
                toastLength: Toast.LENGTH_LONG);
          }
          isDownload.value = false;
          debugPrint("PATH: ${'$_localPath/$_fileName'}");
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
}
