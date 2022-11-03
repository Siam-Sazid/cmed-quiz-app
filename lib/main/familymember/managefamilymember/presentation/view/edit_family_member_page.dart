import 'dart:io';

import 'package:age_calculator/age_calculator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/main/masterdata/utils/master_data_constant.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../utils/date_utils.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widget/cmed_birth_date_picker.dart';
import '../../../../../widget/cmed_dropdown_item_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../../../widget/dialog/cmed_file_upload_download_dialog.dart';
import '../../../../home/presentation/view/home_page.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/edit_family_member_controller.dart';

class EditFamilyMemberPage extends GetView<EditFamilyMemberController> {
  static String PATH = '/edit_family_member_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        body: SafeArea(
          child: Obx(() => Column(
                children: [
                  CMEDHeaderWithBack(
                    "Edit Family Member",
                  ),
                  const SizedBox(
                    height: 16,
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Card(
                          shadowColor: CMEDColor.primaryColor,
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: Form(
                              key: controller.formKey,
                              autovalidateMode: AutovalidateMode.onUserInteraction,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  const SizedBox(
                                    height: 12,
                                  ),
                                  InkWell(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 12,
                                          ),
                                          Expanded(
                                              flex: 7,
                                              child: Text('label_change_profile_picture'.tr, style: const TextStyle(color: CMEDColor.blackColor, fontSize: 14, fontWeight: FontWeight.bold))),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          Obx(() => Expanded(
                                            flex: 1,
                                            child: CachedNetworkImage(
                                              imageUrl:controller.familyMember.value.getPhotoUrl(),
                                              imageBuilder: (context, imageProvider) => Container(
                                                width: 80.0,
                                                height: 80.0,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.grey.shade100,
                                                  image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                                                ),
                                              ),
                                              placeholder: (context, url) => SvgPicture.asset("assets/images/default_user.svg"),
                                              errorWidget: (context, url, error) => SvgPicture.asset("assets/images/default_user.svg"),
                                            ),
                                          )),
                                          const SizedBox(
                                            width: 12,
                                          ),
                                        ],
                                      ),
                                      // onTap: () {

                                      onTap: () => {
                                        if (!controller.isUploading.value)
                                          {
                                            CMEDFileUploadDownloadDialogs.showProfilePictureUploadDialog('label_edit_profile_picture'.tr, onClickButton: (File data) {
                                              controller.uploadProfilePicture(data);
                                            }),
                                          }
                                      }),

                                  Obx(() => Visibility(
                                    visible: controller.isUploading.value,
                                    child: Row(
                                      children: [
                                        const SizedBox(
                                          width: 4,
                                        ),
                                        Expanded(
                                          child: LinearPercentIndicator(
                                            lineHeight: 6.0,
                                            leading: Text(
                                              "Uploading",
                                              style: CMEDTextUtils.labelTextStyle,
                                            ),
                                            trailing: Text(
                                              "${controller.uploadingPercent.value.toInt().toString()}%",
                                              style: CMEDTextUtils.labelTextStyle,
                                            ),
                                            percent: (controller.uploadingPercent.value.toPrecision(2) / 100).toPrecision(1),
                                            barRadius: const Radius.circular(8.0),
                                            backgroundColor: CMEDColor.selectedItemColor,
                                            progressColor: CMEDColor.primaryColor,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 4,
                                        ),
                                      ],
                                    ),
                                  )),

                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_phone_num'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: CMEDTextField(
                                      '',
                                      textEditingController: controller.phoneController,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                      onSaved: (value) {
                                        controller.phoneText = value!;
                                      },
                                      onValidator: (value) {
                                        return controller.validatePhoneNumber(value!);
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_first_name_for_edit'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: CMEDTextField(
                                      '',
                                      onSaved: (value) {
                                        controller.firstName = value!;
                                      },
                                      onValidator: (value) {
                                        return controller.validateFirstName(value);
                                      },
                                      textEditingController: controller.firstNameController,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_last_name'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: CMEDTextField(
                                      "",
                                      textEditingController: controller.lastNameController,
                                      onSaved: (value) {
                                        controller.lastName = value!;
                                      },
                                      onValidator: (value) {
                                        return controller.validateLastName(value);
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_email_id'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: CMEDTextField(
                                      "",
                                      textEditingController: controller.emailController,
                                      onSaved: (value) {
                                        controller.email = value!;
                                      },
                                      onValidator: (value) {
                                        return controller.validateEmail(value);
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_date_of_birth'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
                                    child: CMEDBirthDatePicker(
                                      hint: CustomDateUtils.format(controller.familyMember.value.birthday),
                                      onDateSelect: (DateTime date) {
                                        controller.birthDate = date;
                                        controller.ageController.text = "${AgeCalculator.age(date).years}";
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  // Padding(
                                  //   padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                  //   child: Text(
                                  //     'label_age'.tr,
                                  //     style: const TextStyle(
                                  //       fontSize: 14.0,
                                  //       color: CMEDColor.blackColor,
                                  //       fontWeight: FontWeight.w600,
                                  //     ),
                                  //   ),
                                  // ),
                                  // Padding(
                                  //   padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                  //   child: CMEDTextField("", isReadOnly: true, textEditingController: controller.ageController),
                                  // ),
                                  // const SizedBox(
                                  //   height: 8.0,
                                  // ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_gender'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  Obx(() => Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                        child: CMEDDropdownItemView(controller.gender.value.labelEn ?? 'label_gender'.tr, () {
                                          CMEDDropdownDialog.showDropdownListDialog('label_gender'.tr, controller.genderList, controller.gender.value, onItemSelected: (MasterDataDTO data) {
                                            controller.gender.value = data;
                                          });
                                        }),
                                      )),
                                  const SizedBox(
                                    height: 12.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_relationship'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                  Obx(() => Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                        child: CMEDDropdownItemView(controller.relationDTO.value.labelEn ?? 'label_self'.tr, () {
                                          if (controller.relationDTO.value.value == MasterDataTypeConstant.TYPE_RELATION_SELF_VALUE) {
                                            CMEDToastUtils.showErrorToast('Relationship Self can not be changed.');
                                            return;
                                          }
                                          CMEDDropdownDialog.showDropdownListDialog('label_relationship'.tr, controller.relationList!, controller.relationDTO.value,
                                              onItemSelected: (MasterDataDTO data) {
                                            controller.relationDTO.value = data;
                                            debugPrint("value: ${data.value}");
                                          });
                                        }),
                                      )),
                                  const SizedBox(
                                    height: 8.0,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),
                  // const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                    child: Stack(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: CMEDWhiteElevatedButton(
                                'label_update'.tr,
                                () => {controller.updateMember()},
                              ),
                            ),
                          ],
                        ),
                        Obx(() {
                          if (controller.isSuccess.value) {
                            Future.delayed(Duration.zero, () async {
                              Get.offAllNamed(HomePage.PATH);
                            });
                          }
                          return Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator()));
                        }),
                      ],
                    ),
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
