import 'dart:io';

import 'package:cmed_user_app_flutter/utils/file_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../utils/color_util.dart';

class CMEDFileUploadDownloadDialogs {
  static void showProfilePictureUploadDialog(
    String titleText, {
    Function? onClickButton,
  }) {
    File? selectedFile;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              color: CMEDColor.whiteColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      onTap: () {
                        FileUtils.takePhoto(ImageSource.camera, (File data) {
                          selectedFile = data;
                          debugPrint("path:${data.path}");
                        });
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: SvgPicture.asset(
                              // width: 48.0,
                              "assets/images/icon_camera.svg",
                            ),
                          ),
                          Expanded(
                              flex: 7,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: Text('label_take_photo'.tr,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: CMEDColor.blackColor,
                                      fontWeight: FontWeight.bold,
                                    )),
                              )),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      onTap: () {
                        FileUtils.takePhoto(ImageSource.gallery, (File data) {
                          selectedFile = data;
                          debugPrint("path:${data.path}");
                        });
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: SvgPicture.asset(
                              // width: 48.0,
                              "assets/images/icon_gallery.svg",
                            ),
                          ),
                          Expanded(
                              flex: 7,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: Text(
                                  'label_upload_from_gallery'.tr,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Align(alignment: Alignment.center, child: Image.file(selectedFile ?? File(''))),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 0.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_save'.tr,
                      () => {
                        if (onClickButton != null)
                          {
                            if (selectedFile != null)
                              {
                                onClickButton(selectedFile),
                              },
                          },
                        Get.back()
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
