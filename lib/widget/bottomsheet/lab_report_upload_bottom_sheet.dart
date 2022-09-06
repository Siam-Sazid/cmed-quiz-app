
import 'dart:io';

import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';


import '../../main/healthrecord/domain/dto/lab_report_dto.dart';
import '../../utils/color_util.dart';
import '../../utils/file_utils.dart';
import '../cmed_birth_date_picker.dart';
import '../cmed_white_elevated_button.dart';

class LabReportUploadBottomSheet extends StatefulWidget {
  LabReportDTO? labReportDTO;
  Function? onItemSelect;


  LabReportUploadBottomSheet(
      {Key? key,
        this.onItemSelect,
        this.labReportDTO,

        })
      : super(key: key);

  @override
  State<LabReportUploadBottomSheet> createState() => _LabReportUploadBottomSheet();
}
class _LabReportUploadBottomSheet extends State<LabReportUploadBottomSheet> {
 File? selectedFile;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.backgroundColor,
      height: MediaQuery.of(context).size.height * 0.85,
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16,16,0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Text(
                    textAlign: TextAlign.center,
                   'Description',
                    style: TextStyle(
                        color: CMEDColor.primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                InkWell(
                  child: const Icon(
                    Icons.cancel,
                    color: CMEDColor.colorGray,
                  ),
                  onTap: () {
                    Get.back();
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 12.0),
                child: Card(
                  child: Column(

                    children: [
                      const SizedBox(
                        height: 12,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'label_test_name'.tr,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: CMEDColor.blackColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 2.0),
                         child: CMEDTextField(
                        // textEditingController: controller.firstNameController,
                        'label_enter_report_name'.tr,
                        onSaved: (value) {
                          // controller.firstName = value!;
                        },
                        onValidator: (value) {
                          // return controller.firstNameIsEmpty(value!);
                        },
                      ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:   [
                            Text(
                             'label_lab_hospital_name'.tr,
                              style: const TextStyle(
                                color: CMEDColor.blackColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w600

                              ),
                            ),
                          ],
                        ),
                      ),


                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 2.0),
                        child: CMEDTextField(
                          // textEditingController: controller.firstNameController,
                          'label_enter_lab_hospital_name'.tr,
                          onSaved: (value) {
                            // controller.firstName = value!;
                          },
                          onValidator: (value) {
                            // return controller.firstNameIsEmpty(value!);
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:   [
                            Text(
                            'label_date_of_test_completion'.tr,
                              style: const TextStyle(
                                color: CMEDColor.blackColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w600

                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 5.0),
                        child: CMEDBirthDatePicker(
                        hint: 'label_enter_date'.tr,
                          onClickFromDate: () => {
                            debugPrint("onClickFromDate click"),
                          },

                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),


                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children:  [
                            InkWell(
                              onTap: () {
                                FileUtils.takePhoto(ImageSource.gallery, (File data) {
                                  selectedFile = data;
                                  setState(() {
                                    debugPrint("selectedFile from gallery:${selectedFile?.path}");
                                  });
                                });
                              },
                              child: SvgPicture.asset(
                                width: 48.0,
                                "assets/images/icon_gallery.svg",
                              ),
                            ),
                            const SizedBox(
                              width: 24,
                            ),
                            InkWell(
                              onTap: () {
                                FileUtils.takePhoto(ImageSource.camera, (File data) {
                                  selectedFile = data;
                                  setState(() {
                                    debugPrint("selectedFile from camera:${selectedFile?.path}");
                                  });
                                });
                              },
                              child: SvgPicture.asset(
                                width: 48.0,
                                "assets/images/icon_camera.svg",
                              ),
                            ),

                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      Visibility(
                          visible: selectedFile != null,
                          child: Align(
                              alignment: Alignment.center,
                              child: AspectRatio(
                                  aspectRatio: 2.1,
                                  child: Image.file(
                                    selectedFile ??File (''),
                                    height: 24,
                                  )))),

                      const SizedBox(
                        height: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),


          // Spacer(),

          Visibility(
            visible: selectedFile != null,
            child: Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton('Upload', () => {
                    }, ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }

}