import 'dart:io';

import 'package:android_path_provider/android_path_provider.dart';
import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../base/base_controller.dart';
import '../../../../prefkey/pref_key.dart';
import '../../domain/dto/prescription_dto.dart';

class PrescriptionDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;
  var prescriptionLink = "".obs;

  late String _localPath;

  final IPrescriptionBaseRepository repository;

  PrescriptionDetailsController({required this.repository});

  @override
  void onInit() {
    prescriptionLink.value = getPrescriptionLink(
        (argumentData[0][PRESCRIPTION] as PrescriptionDTO).id);
    _prepare();
    super.onInit();
  }

  String getPrescriptionLink(int? prescriptionId) {
    return "${Environment.environment?.baseUrl}${AllUrl.getPrescriptionFileUrl(prescriptionId, getStorage.read(PrefKey.keyAccessToken))}";
  }

  Future<void> _prepare() async {
    final hasGranted = await _checkPermission();
    if (hasGranted) {
      await _prepareSaveDir();
    }
  }

  Future<void> downloadFile() async {
    final taskId = await FlutterDownloader.enqueue(
      url: prescriptionLink.value,
      savedDir: _localPath,
      saveInPublicStorage: true,
      showNotification: true,
      // show download progress in status bar (for Android)
      openFileFromNotification:
          true, // click on notification to open downloaded file (for Android)
    );
  }

  Future<void> _prepareSaveDir() async {
    _localPath = (await _findLocalPath())!;
    final savedDir = Directory(_localPath);
    final hasExisted = savedDir.existsSync();
    if (!hasExisted) {
      await savedDir.create();
    }
  }

  Future<String?> _findLocalPath() async {
    String? externalStorageDirPath;
    if (Platform.isAndroid) {
      try {
        externalStorageDirPath = await AndroidPathProvider.downloadsPath;
      } catch (e) {
        final directory = await getExternalStorageDirectory();
        externalStorageDirPath = directory?.path;
      }
    } else if (Platform.isIOS) {
      externalStorageDirPath =
          (await getApplicationDocumentsDirectory()).absolute.path;
    }
    return externalStorageDirPath;
  }

  Future<bool> _checkPermission() async {
    if (Platform.isIOS) {
      return true;
    }

    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (Platform.isAndroid && androidInfo.version.sdkInt! <= 28) {
      final status = await Permission.storage.status;
      if (status != PermissionStatus.granted) {
        final result = await Permission.storage.request();
        if (result == PermissionStatus.granted) {
          return true;
        }
      } else {
        return true;
      }
    } else {
      return true;
    }
    return false;
  }
}
