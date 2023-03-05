import 'dart:io';

import 'package:android_path_provider/android_path_provider.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class FileUtils {
  static const int DEFAULT_IMAGE_QUALITY_PERCENT = 80;
  static const double DEFAULT_IMAGE_HEIGHT = 720;
  static const double DEFAULT_IMAGE_WIDTH = 1280;

  static const int TERGET_IMAGE_HEIGHT = 600;
  static const int TERGET_IMAGE_WIDTH = 600;

  static final ImagePicker _picker = ImagePicker();

  static void takePhoto(ImageSource source, Function onImageSelect) async {
    final pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: DEFAULT_IMAGE_QUALITY_PERCENT,
        maxWidth: DEFAULT_IMAGE_HEIGHT,
        maxHeight: DEFAULT_IMAGE_WIDTH);
    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      int sizeInBytes = imageFile.lengthSync();
      // double sizeInKb = sizeInBytes / (1024 * 1);
      // if (sizeInKb > 1026) {
      File compressedFile = await _compressFile(imageFile);
      onImageSelect(compressedFile);
      // } else {
      //   onImageSelect(imageFile);
      // }
    }
  }

  static void takeFile({List<String>? allowedExtensions, required double sizeLimitInMB, required Function onFileSelect}) async {
    FilePickerResult? pickedFile = await FilePicker.platform.pickFiles(
      type: FileType.custom, allowedExtensions: allowedExtensions??['jpg', 'png','jpeg', 'pdf']
    );

    if (pickedFile != null) {
      File file = File(pickedFile.files.single.path!);

      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      print(sizeInMb);
      if (sizeInMb <= sizeLimitInMB){
        onFileSelect(file) ;
      }
    }
  }

  static bool isImage(File f) {
    String? mime = lookupMimeType(f.path);
    String? fileType;
    String? mimeType;
    try {
      if (mime != null) {
        fileType = mime.split("/")[0];
        mimeType = mime.split("/")[1];
      }
      if (mimeType == null || fileType == null) {
        return false;
      } else {
        return fileType == "image";
      }
    } catch (e) {
      return false;
    }
  }



  static Future<File> _compressFile(File file) async {
    try {
      ImageProperties properties =
          await FlutterNativeImage.getImageProperties(file.path);
      File compressedFile = await FlutterNativeImage.compressImage(file.path,
          quality: DEFAULT_IMAGE_QUALITY_PERCENT,
          targetWidth: TERGET_IMAGE_WIDTH,
          targetHeight: (((properties.height ?? 720) * TERGET_IMAGE_HEIGHT) /
                  (properties.width ?? 1280))
              .round());
      return compressedFile;
    } catch (e) {
      File compressedFile = await FlutterNativeImage.compressImage(file.path,
          quality: DEFAULT_IMAGE_QUALITY_PERCENT);
      return compressedFile;
    }
  }

  static String? getFileNameFromFile(File? f) {
    return f?.path.split("/").last;
  }

  static MediaType? getMediaTypeFromFile(File f) {
    String? mime = lookupMimeType(f.path);
    String? fileType;
    String? mimeType;
    try {
      if (mime != null) {
        fileType = mime.split("/")[0];
        mimeType = mime.split("/")[1];
      }
      if (mimeType == null || fileType == null) {
        return null;
      } else {
        return MediaType(fileType, mimeType);
      }
    } catch (e) {
      return null;
    }
  }

  static Future<String?> findLocalPath() async {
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

  static Future<bool> checkPermission() async {
    if (Platform.isIOS) {
      return true;
    }

    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    if (Platform.isAndroid && androidInfo.version.sdkInt! > 29) {
      final status = await Permission.mediaLibrary.status;
      if (status != PermissionStatus.granted) {
        final result = await Permission.mediaLibrary.request();
        if (result == PermissionStatus.granted) {
          return true;
        }
      } else {
        return true;
      }
    } else {
      final status = await Permission.storage.status;
      if (status != PermissionStatus.granted) {
        final result = await Permission.storage.request();
        if (result == PermissionStatus.granted) {
          return true;
        }
      } else {
        return true;
      }
    }
    return false;
  }
}
