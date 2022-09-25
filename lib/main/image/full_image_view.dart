import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/main/image/full_image_controller.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class FullImageView extends GetView<FullImageController> {
  static String PATH = '/full_image_view';

  @override
  Widget build(BuildContext context) {
    return SafeArea(

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: CMEDColor.blackColor,
          leading: BackButton(
            color: Colors.white,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Container(
          color: CMEDColor.blackColor,
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Obx(
                    () => PhotoView(
                      enableRotation: false,
                      minScale: PhotoViewComputedScale.contained * 0.8,
                      maxScale: PhotoViewComputedScale.covered * 3.5,
                      initialScale: PhotoViewComputedScale.contained,
                      basePosition: Alignment.center,
                      imageProvider: _getImageProvider()),

                  ),
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }

  ImageProvider? _getImageProvider(){
    if( controller.isLocalFile.value) {
      return FileImage(File(controller.imageUrl.value));
    }else {
      return CachedNetworkImageProvider(controller.imageUrl.value,);
    }
  }
}
