import 'dart:io';

import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/doctor_dto.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../enum/file_upload_enum.dart';
import '../../main/fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
import '../../utils/color_util.dart';
import '../../utils/date_utils.dart';
import '../../utils/file_utils.dart';
import '../../utils/toast_utils.dart';
import '../cmed_birth_date_picker.dart';
import '../cmed_white_elevated_button.dart';

class PrescriptionUploadBottomSheet extends BaseStatefulWidget {
  Function? onUploadClick;
  List<DoctorDTO>? doctors;

  PrescriptionUploadBottomSheet({Key? key, this.onUploadClick, this.doctors})
      : super(key: key);

  @override
  State<PrescriptionUploadBottomSheet> createState() =>
      _PrescriptionUploadBottomSheet();
}

class _PrescriptionUploadBottomSheet
    extends State<PrescriptionUploadBottomSheet> {
  File? selectedFile;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController doctorNameController = TextEditingController(text: '');
  TextEditingController labNameController = TextEditingController(text: '');
  var doctorName = '';
  var selectedDate = DateTime.now().obs;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Container(
        color: CMEDColor.backgroundColor,
        height: MediaQuery.of(context).size.height / 2,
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
                                  'label_doctor_name'.tr,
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
                            child: Row(
                              children: [
                                Expanded(
                                  child: CMEDTextField(
                                    textEditingController: doctorNameController,
                                    'hint_doctor_name'.tr,
                                    onSaved: (value) {
                                      doctorName = value;
                                    },
                                    onValidator: (value) {
                                      return validateField(value);
                                    },
                                  ),
                                ),
                                Visibility(
                                  visible: widget.doctors?.isNotEmpty ?? false,
                                  child: DropdownButton2(
                                    customButton: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: const BoxDecoration(
                                          color:
                                              CMEDColor.accentBackgroundColor),
                                      margin: const EdgeInsets.only(
                                          top: 2, left: 2),
                                      child: const Icon(
                                        Icons.arrow_drop_down_sharp,
                                        color: CMEDColor.primaryColor,
                                      ),
                                    ),
                                    dropdownWidth: 300,
                                    underline: const SizedBox(),
                                    items: widget.doctors
                                        ?.map<DropdownMenuItem<DoctorDTO>>(
                                            (DoctorDTO value) {
                                      return DropdownMenuItem<DoctorDTO>(
                                        value: value,
                                        child: Text(value.name ?? ''),
                                      );
                                    }).toList(),
                                    onChanged: (value) {
                                      doctorNameController.text =
                                          (value as DoctorDTO).name ?? "";
                                    },
                                  ),
                                )
                              ],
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
                                  'label_prescription_date'.tr,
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
                              isShowCurrentDate: true,
                              title: CustomDateUtils.format(
                                  selectedDate.value.millisecondsSinceEpoch),
                              hint: CustomDateUtils.format(
                                  selectedDate.value.millisecondsSinceEpoch),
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

                                    FileUtils.takeFile(sizeLimitInMB: 10, onFileSelect: (File data) {
                                      selectedFile = data;
                                      setState(() {
                                        debugPrint("selectedFile from gallery:${selectedFile?.path}");
                                      });
                                    });
                                  },
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(
                                        width: 48.0,
                                        "assets/images/icon_gallery.svg",
                                      ),
                                      Text('Gallery', style: CMEDTextUtils.labelTextStyle,)
                                    ],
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
                                  child: Column(
                                    children: [
                                      SvgPicture.asset(
                                        width: 48.0,
                                        "assets/images/icon_camera.svg",
                                      ),
                                      Text('Camera', style: CMEDTextUtils.labelTextStyle,)
                                    ],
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
                                        child: selectedFile != null && FileUtils.isImage(selectedFile!) ? Image.file(
                                          selectedFile ?? File(''),
                                          height: 56,
                                        ): const Icon(Icons.file_copy_rounded),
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
        doctorName: doctorNameController.value.text,
        prescriptionDate: selectedDate.value.millisecondsSinceEpoch,
        fileType: FileUploadEnum.PRESCRIPTION.name);
  }

  String? validateField(String? value) {
    if (value == null) return 'error_message_empty_field'.tr;
    if (value.trim().isEmpty) {
      return 'error_message_empty_field'.tr;
    }
    return null;
  }
}
