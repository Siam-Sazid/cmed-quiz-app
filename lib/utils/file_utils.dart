import 'dart:io';

import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:get/get.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

class FileUtils {
  static const int DEFAULT_IMAGE_QUALITY_PERCENT = 80;
  static const double DEFAULT_IMAGE_HEIGHT = 720;
  static const double DEFAULT_IMAGE_WIDTH = 1280;

  static const int TERGET_IMAGE_HEIGHT = 600;
  static const int TERGET_IMAGE_WIDTH = 600;

  static ImagePicker _picker = ImagePicker();

  static void takePhoto(ImageSource source,Function onImageSelect) async {
      final pickedFile = await _picker.pickImage(source: source, imageQuality: DEFAULT_IMAGE_QUALITY_PERCENT, maxWidth: DEFAULT_IMAGE_HEIGHT, maxHeight: DEFAULT_IMAGE_WIDTH);
      if (pickedFile != null) {
        File imageFile = File(pickedFile.path);
        int sizeInBytes = imageFile.lengthSync();
        double sizeInKb = sizeInBytes / (1024 * 1);
        if (sizeInKb > 1026) {
        File  compressedFile =  await _compressFile(imageFile);
        onImageSelect(compressedFile);
        }else {
          onImageSelect(imageFile);
        }
      }
  }

  static Future<File> _compressFile(File file) async {
    try {
      ImageProperties properties = await FlutterNativeImage.getImageProperties(file.path);
      MultipartFile d = MultipartFile(File(""), filename: "", contentType: "");
      File compressedFile = await FlutterNativeImage.compressImage(file.path,
          quality: DEFAULT_IMAGE_QUALITY_PERCENT, targetWidth: TERGET_IMAGE_WIDTH, targetHeight: (((properties.height ?? 720) * TERGET_IMAGE_HEIGHT) / (properties.width ?? 1280)).round());
      return compressedFile;
    } catch (e) {
      File compressedFile = await FlutterNativeImage.compressImage(file.path, quality: DEFAULT_IMAGE_QUALITY_PERCENT);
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
}
