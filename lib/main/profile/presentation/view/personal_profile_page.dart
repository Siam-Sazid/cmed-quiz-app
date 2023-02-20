import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/personal_profile_controller.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../../widget/dialog/cmed_file_upload_download_dialog.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../../../address/presentation/view/address_details_page.dart';

class PersonalProfilePage extends GetView<PersonalProfileController> {
  static String PATH = '/personal_profile_page';

  PersonalProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    controller.initData();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /*CMEDHeaderWithBackWithOutUserName(
              'label_user_profile'.tr,
            ),
            const SizedBox(
              height: 8,
            ),*/
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 4,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
                      child: Card(
                        shadowColor: CMEDColor.primaryColor,
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Obx(() => Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  InkWell(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Expanded(
                                              flex: 7,
                                              child: Text('label_change_your_profile_picture'.tr, style: const TextStyle(color: CMEDColor.blackColor, fontSize: 14, fontWeight: FontWeight.bold))),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          Obx(() => Expanded(
                                                flex: 1,
                                                child: CachedNetworkImage(
                                                  imageUrl: controller.userProfile.value.getProfilePhotoUrl(),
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
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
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

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Obx(() => InkWell(
                                        onTap: () => {
                                          controller.initTextEditorController(),
                                          CMEDInputDialogs.showSingleInputDialog('label_edit_first_name'.tr,
                                              inputLabelText: 'label_first_name_for_edit'.tr,
                                              textEditingController: controller.firstNameController,
                                              onSaved: (value) {
                                                controller.firstName = value!;
                                              },
                                              onValidator: (value) {
                                                return controller.validateFirstName(value);
                                              },
                                              onClickButton: () => {controller.updateProfile()}),
                                        },
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                              child: Text(
                                                'label_first_name_for_edit'.tr,
                                                style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 4,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                              child: Text(
                                                controller.userProfile.value.firstName ?? '',
                                                style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      controller.initTextEditorController(),
                                      CMEDInputDialogs.showSingleInputDialog('label_edit_first_name'.tr,
                                          inputLabelText: 'label_last_name'.tr,
                                          textEditingController: controller.lastNameController,
                                          formKey: controller.formKey,
                                          onSaved: (value) {
                                            controller.lastName = value!;
                                          },
                                          onValidator: (value) {
                                            return controller.validateLastName(value);
                                          },
                                          onClickButton: () => {controller.updateProfile()}),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_last_name'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            controller.userProfile.value.getLastName(),
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      controller.initTextEditorController(),
                                      CMEDInputDialogs.showSingleInputDialog('label_edit_email'.tr,
                                          keyboardType: TextInputType.emailAddress,
                                          inputLabelText: 'label_email_id'.tr,
                                          textEditingController: controller.emailController,
                                          onSaved: (value) {
                                            controller.email = value;
                                          },
                                          onValidator: (value) {
                                            return controller.validateEmail(value);
                                          },
                                          onClickButton: () => {controller.updateProfile()}),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_email_id'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            controller.userProfile.value.email?.trim() ?? 'N/A',
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      controller.initTextEditorController(),
                                      CMEDInputDialogs.showSingleInputDialog('label_edit_nid'.tr,
                                          inputLabelText: 'label_nid'.tr,
                                          keyboardType: TextInputType.number,
                                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                          textEditingController: controller.nationalIdController,
                                          formKey: controller.formKey,
                                          onSaved: (value) {
                                            controller.nationalId = value!;
                                          },
                                          onValidator: (value) {
                                            return controller.validateNationalId(value);
                                          },
                                          onClickButton: () => {controller.updateProfile()}),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_nid'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            controller.userProfile.value.getNationalId(),
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      CMEDDropdownDialog.showDropdownListDialog('label_edit_gender'.tr, controller.genderList, controller.genderObject.value, onItemSelected: (data) {
                                        MasterDataDTO masterData = data;
                                        controller.genderObject.value = masterData;
                                        controller.gender.value = getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? masterData.labelEn ?? '' : masterData.labelBn ?? '';
                                        controller.userProfile.value.gender = masterData.value;
                                        controller.userProfile.value.genderDTO = masterData;
                                        controller.updateProfile();
                                      }),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_gender'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            controller.gender.value,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      CustomDateUtils.openDatePicker(context, (data) {
                                        DateTime dt = data;
                                        controller.userProfile.value.birthday = dt.millisecondsSinceEpoch;
                                        controller.birthDate.value = dt.millisecondsSinceEpoch;
                                        controller.updateProfile();
                                      },
                                          initialDateTime:
                                              controller.userProfile.value.birthday != null ? DateTime.fromMillisecondsSinceEpoch(controller.userProfile.value.birthday ?? 0) : DateTime.now()),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_date_of_birth'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            CustomDateUtils.format(controller.birthDate.value),
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  //new field
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      CMEDDropdownDialog.showDropdownListDialog('label_edit_blood_group'.tr, controller.bloodGroupList, controller.bloodGroup.value, onItemSelected: (data) {
                                        MasterDataDTO masterData = data;
                                        controller.bloodGroup.value = masterData;
                                        controller.userProfile.value.bloodGroup = masterData.value;
                                        controller.userProfile.value.bloodGroupDTO = masterData;
                                        controller.updateProfile();
                                      }),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_blood_group'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.bloodGroup.value.labelEn ?? '' : controller.bloodGroup.value.labelBn ?? '',
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      controller.initTextEditorController(),
                                      CMEDInputDialogs.showHeightInputDialog(
                                          heightFtController: controller.heightFtController,
                                          onFeetSaved: (value) {
                                            controller.heightFt = value!;
                                          },
                                          onFeetValidator: (value) {
                                            return controller.validateHeightInFeet(value);
                                          },
                                          heightInchController: controller.heightInchController,
                                          onInchSaved: (value) {
                                            controller.heightInch = value!;
                                          },
                                          onInchValidator: (value) {
                                            return controller.validateHeightInInch(value);
                                          },
                                          heightInCmController: controller.heightCentimeterController,
                                          onCentimeterSaved: (value) {
                                            controller.heightCentimeter = value!;
                                          },
                                          onCentimeterValidator: (value) {
                                            return controller.validateHeightInCentimeter(value);
                                          },
                                          onClickButton: (data) {
                                            controller.userProfile.value.height = data;
                                            controller.convertCentimeterToFeetInch();
                                            controller.updateProfile();
                                          }),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_height'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            controller.height.value,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      Get.toNamed(AddressDetailsPage.PATH, arguments: {
                                        KEY_ADDRESS: controller.remoteAddress.value,
                                      })?.then((result) => {
                                            if (result != null)
                                              {
                                                controller.userProfile.value.presentAddressId = result[0][KEY_ADDRESS_ID],
                                                controller.getRemoteAddress(),
                                                if(result[0][KEY_IS_NEW_ADDRESS])
                                                controller.updateProfile()
                                              }
                                          })
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_address'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Obx(() => Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                              child: Text(
                                                controller.showAbleAddress.value,
                                                style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                              ),
                                            )),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  InkWell(
                                    onTap: () => {
                                      CMEDDropdownDialog.showDropdownListDialog('label_edit_occupation'.tr, controller.occupationList, controller.occupation.value, onItemSelected: (data) {
                                        MasterDataDTO masterData = data;
                                        controller.occupation.value = masterData;
                                        controller.userProfile.value.primaryOccupation = masterData.value;
                                        controller.updateProfile();
                                      }),
                                    },
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            'label_occupation'.tr,
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 4,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.occupation.value.labelEn ?? '' : controller.occupation.value.labelBn ?? '',
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 8,
                                  ),
                                  const Divider(height: 1,color: CMEDColor.disableColor,),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Visibility(
                                    visible: controller.userProfile.value.organizationName?.isNotEmpty ?? false,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                      child: Text(
                                        'label_organization'.tr,
                                        style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Visibility(
                                    visible: controller.userProfile.value.organizationName?.isNotEmpty ?? false,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                      child: Text(
                                        controller.userProfile.value.organizationName ?? 'N/A',
                                        style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),

                                ],
                              )),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const String KEY_ADDRESS = 'address_dto';
const String KEY_ADDRESS_ID = 'address_id';
const String KEY_IS_NEW_ADDRESS = 'is_new_address';
