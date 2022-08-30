import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../home/bindings/home_binding.dart';
import '../../../../home/presentation/view/home_page.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/edit_family_member_controller.dart';

class EditFamilyMemberPage extends GetView<EditFamilyMemberController> {
  static String PATH = '/edit_family_member_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(() => Column(
              children: [
                CMEDHeaderWithBack(
                  "Edit Family Member",
                  onClickAction: () => {},
                ),
                const SizedBox(
                  height: 12,
                ),

                 CachedNetworkImage(
                  imageUrl: controller.familyMember.value.getPhotoUrl(),
                  imageBuilder: (context, imageProvider) => Container(
                    width: Utils.DEFAULT_PROFILE_IMAGE_SIZE_LARGE,
                    height: Utils.DEFAULT_PROFILE_IMAGE_SIZE_LARGE,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade100,
                      image: DecorationImage(
                          image: imageProvider, fit: BoxFit.cover),
                    ),
                  ),
                  placeholder: (context, url) => SvgPicture.asset("assets/images/default_user.svg",width: Utils.DEFAULT_PROFILE_IMAGE_SIZE_LARGE,),
                  errorWidget: (context, url, error) => SvgPicture.asset("assets/images/default_user.svg",width: Utils.DEFAULT_PROFILE_IMAGE_SIZE_LARGE),
                ),

                const SizedBox(
                  height: 12,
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: <Widget>[
                              const SizedBox(
                                height: 16.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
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
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: CMEDTextField('',
                                    textEditingController:
                                        controller.phoneController),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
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
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: CMEDTextField(
                                  '',
                                  textEditingController:
                                      controller.firstNameController,
                                ),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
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
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: CMEDTextField("",
                                    textEditingController:
                                        controller.lastNameController),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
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
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: CMEDTextField("",
                                    textEditingController:
                                        controller.emailController),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: Text(
                                  'label_date_of_birth'.tr,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: CMEDTextField(
                                  "",
                                  suffixIcon:
                                      const Icon(Icons.date_range_rounded),
                                ),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: Text(
                                  'label_age'.tr,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: CMEDTextField("",
                                    textEditingController: controller.ageController),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: Text(
                                  'label_gender'.tr,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              CMEDDropdownWidget(
                                [
                                  MasterDataDTO(labelEn: 'Male', value: 0),
                                  MasterDataDTO(labelEn: 'Female', value: 1),
                                ],
                                dropdownTitle: "Gender",
                                onItemSelected: (item) {
                                  MasterDataDTO data = item;
                                  controller.gender= data.value;
                                  debugPrint(

                                      "item: ${data.labelEn} value: ${data.value}");
                                },
                              ),
                              const SizedBox(
                                height: 12.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 0.0, horizontal: 12),
                                child: Text(
                                  'label_relationship'.tr,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 8.0,
                              ),
                              CMEDDropdownWidget(
                                [
                                  MasterDataDTO(labelEn: 'Sister', value: 0),
                                ],
                                dropdownTitle: "Sister",
                                onItemSelected: (item) {
                                  MasterDataDTO data = item;
                                  controller.relation = item.value;
                                  debugPrint(
                                      "item: ${data.labelEn} value: ${data.value}");
                                },
                              ),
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

                const SizedBox(
                  height: 8,
                ),
                // const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 12.0),
                  child: Stack(
                    children:[ Row(
                      children: [
                        Expanded(
                          child: CMEDWhiteElevatedButton(
                            'label_update'.tr,
                            () => {
                              controller.updateMember()
                            },
                          ),
                        ),
                      ],
                    ),
                      Obx(() {
                        if (controller.isSuccess.value) {
                          Future.delayed(Duration.zero, () async {
                            Get.off(HomePage(),
                                binding: HomeBinding());
                          });
                        }
                        return Visibility(
                            visible: controller.isLoading.value,
                            child: const Center(
                                child: CircularProgressIndicator()));
                      }),
          ],
                  ),
                ),
              ],
            )),
      ),
    );
  }
}
