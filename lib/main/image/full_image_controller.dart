import 'dart:io';

import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:get/get.dart';
import '../../widget/cmed_header_without_back.dart';

class FullImageController extends IBaseController{
  dynamic argumentData = Get.arguments;

  var imageUrl = ''.obs;
  var isLocalFile = false.obs;

  @override
  void onInit() {
    super.onInit();
    imageUrl.value = argumentData[0][FULL_IMAGE_URL];
    if(argumentData[1][IS_LOCAL_IAMGE]!=null) {
      isLocalFile.value = argumentData[1][IS_LOCAL_IAMGE];
    }
  }
  
}