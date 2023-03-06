import 'dart:io';

import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

import '../../enum/file_upload_enum.dart';
import '../../main/fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
import '../../utils/color_util.dart';
import '../../utils/date_utils.dart';
import '../../utils/file_utils.dart';
import '../cmed_birth_date_picker.dart';
import '../cmed_white_elevated_button.dart';

class LabReportUploadBottomSheet extends BaseStatefulWidget {
  Function? onUploadClick;

  LabReportUploadBottomSheet({
    Key? key,
    this.onUploadClick,
  }) : super(key: key);

  @override
  State<LabReportUploadBottomSheet> createState() =>
      _LabReportUploadBottomSheet();
}

class _LabReportUploadBottomSheet extends State<LabReportUploadBottomSheet> {
  File? selectedFile;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController testNameController = TextEditingController(text: '');
  TextEditingController labNameController = TextEditingController(text: '');
  var testName = '';
  var labName = '';
  var selectedDate = DateTime.now().obs;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Container(
        color: CMEDColor.backgroundColor,
        height: MediaQuery.of(context).size.height * 0.75,
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      textAlign: TextAlign.center,
                      'label_description'.tr,
                      style: const TextStyle(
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
            const SizedBox(
              height: 4,
            ),
            Expanded(
              child: Form(
                key: formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8.0, vertical: 12.0),
                    child: Card(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 12,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 0.0),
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
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 0.0),
                            child: CMEDTextField(
                              textEditingController: testNameController,
                              'label_enter_report_name'.tr,
                              onSaved: (value) {
                                testName = value;
                              },
                              onValidator: (value) {
                                return validateField(value);
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 0.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'label_lab_hospital_name'.tr,
                                  style: const TextStyle(
                                      color: CMEDColor.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 0.0),
                            child: CMEDTextField(
                              textEditingController: labNameController,
                              'label_enter_lab_hospital_name'.tr,
                              onSaved: (value) {
                                labName = value;
                              },
                              onValidator: (value) {
                                return validateField(value);
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 2.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'label_date_of_test_completion'.tr,
                                  style: const TextStyle(
                                      color: CMEDColor.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 0.0),
                            child: CMEDBirthDatePicker(
                              title: CustomDateUtils.format(
                                  selectedDate.value.millisecondsSinceEpoch),
                              hint: CustomDateUtils.format(
                                  selectedDate.value.millisecondsSinceEpoch),
                              isShowCurrentDate: true,
                              onDateSelect: (DateTime date) {
                                selectedDate.value = date;
                                debugPrint("onDateSelect:$date");
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () {
                                    // FileUtils.takePhoto(ImageSource.gallery, (File data) {
                                    //   selectedFile = data;
                                    //   setState(() {
                                    //     debugPrint("selectedFile from gallery:${selectedFile?.path}");
                                    //   });
                                    // });

                                    FileUtils.takeFile(
                                        sizeLimitInMB: 10,
                                        onFileSelect: (File data) {
                                          selectedFile = data;
                                          setState(() {
                                            debugPrint(
                                                "selectedFile from gallery:${selectedFile?.path}");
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
                                    FileUtils.takePhoto(ImageSource.camera,
                                        (File data) {
                                      selectedFile = data;
                                      setState(() {
                                        debugPrint(
                                            "selectedFile from camera:${selectedFile?.path}");
                                      });
                                    });
                                  },
                                  child: SvgPicture.asset(
                                    width: 48.0,
                                    "assets/images/icon_camera.svg",
                                  ),
                                ),
                                Visibility(
                                  visible: selectedFile != null,
                                  child: const SizedBox(
                                    width: 24,
                                  ),
                                ),
                                Visibility(
                                    visible: selectedFile != null,
                                    child: Card(
                                      child: Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: selectedFile != null &&
                                                FileUtils.isImage(selectedFile!)
                                            ? Image.file(
                                                selectedFile ?? File(''),
                                                height: 56,
                                              )
                                            : const Icon(
                                                Icons.file_copy_rounded),
                                      ),
                                    )),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Spacer(),

            Visibility(
              visible: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 12.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_upload'.tr,
                        () {
                          final isValid = formKey.currentState!.validate();
                          if (!isValid) return;
                          formKey.currentState!.save();
                          if (selectedFile == null) {
                            CMEDToastUtils.showErrorToast(
                                'label_select_file'.tr);
                            return;
                          }
                          if (widget.onUploadClick != null) {
                            widget.onUploadClick!(getFormData());
                          }
                          Get.back();
                        },
                      ),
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
      ),
    );
  }

  LabReportPrescriptionUploadRequestDTO? getFormData() {
    if (selectedFile == null) return null;
    return LabReportPrescriptionUploadRequestDTO(
        file: selectedFile,
        name: FileUtils.getFileNameFromFile(selectedFile),
        reportName: testNameController.value.text,
        labName: labNameController.value.text,
        reportDate: selectedDate.value.millisecondsSinceEpoch,
        fileType: FileUploadEnum.LAB_REPORT.name);
  }

  String? validateField(String? value) {
    if (value == null) return 'error_message_empty_field'.tr;
    if (value.trim().isEmpty) {
      return 'error_message_empty_field'.tr;
    }
    return null;
  }
}
