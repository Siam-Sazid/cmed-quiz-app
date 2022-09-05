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
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: SingleFileUploadContent(
          titleText,
          onClickButton: onClickButton,
        ));
  }
}

class SingleFileUploadContent extends StatefulWidget {
  String titleText;
  Function? onClickButton;

  SingleFileUploadContent(this.titleText, {Key? key, this.onClickButton}) : super(key: key);

  @override
  State<SingleFileUploadContent> createState() => _SingleFileUploadContentState();
}

class _SingleFileUploadContentState extends State<SingleFileUploadContent> {
  File? selectedFile;

  @override
  Widget build(BuildContext context) {
    return Column(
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
                      setState(() {
                        debugPrint("selectedFile from camera:${selectedFile?.path}");
                      });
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
                      setState(() {
                        debugPrint("selectedFile from gallery:${selectedFile?.path}");
                      });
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
        Visibility(
            visible: selectedFile != null,
            child: Align(
                alignment: Alignment.center,
                child: AspectRatio(
                    aspectRatio: 2.1,
                    child: Image.file(
                      selectedFile ?? File(''),
                      height: 100,
                    )))),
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
                    if (widget.onClickButton != null){
                        if (selectedFile != null){
                            widget.onClickButton!(selectedFile),
                          },
                      },
                    Get.back()
                  },
                ),
              ),

              const SizedBox(
                width: 12.0,
              ),
              Expanded(
                child: CMEDWhiteElevatedButton(
                  'label_cancel'.tr,
                      () => {Get.back()},
                  buttonTextColor: CMEDColor.colorRed,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
