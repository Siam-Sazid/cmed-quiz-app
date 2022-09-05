import 'dart:io';

import 'package:cmed_user_app_flutter/utils/file_utils.dart';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';


class ImageUploadRequestDTO {
  File? file;
  String? namespace;

  ImageUploadRequestDTO({this.file, this.namespace});

  ImageUploadRequestDTO.fromJson(Map<String, dynamic> json) {
    file = json['file'];
    namespace = json['namespace'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['file'] = file;
    data['namespace'] = namespace;
    return data;
  }

  FormData? getFormData() {
    if (file == null) return null;
    if (FileUtils.getMediaTypeFromFile(file!) != null) {
      return FormData({"file": MultipartFile(file,
          filename: FileUtils.getFileNameFromFile(file) ?? 'profile_picture_${DateTime.now().millisecond}'),
          "namespace": namespace});
    } else {
      return FormData({"file": MultipartFile(file,
          filename: FileUtils.getFileNameFromFile(file) ?? 'profile_picture_${DateTime.now().millisecond}'),
          "namespace": namespace});
    }
  }
}
