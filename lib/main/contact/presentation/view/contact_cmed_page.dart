import 'package:cmed_user_app_flutter/main/contact/presentation/controller/contact_cmed_controller.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/otp/cmed_simple_header_with_back.dart';

class ContactCMEDPage extends GetView<ContactCMEDController> {
  static String PATH = '/contact_cmed';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDSimpleHeaderWithBack(
              'contact_cmed'.tr,
              onClickAction: () => {

              },
            ),
            Expanded(
              child: ListView(
                scrollDirection: Axis.vertical,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Form(
                        key: controller.formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'label_title'.tr,
                              style: CMEDTextUtils.header1TextStyle,
                            ),
                            CMEDTextField(
                              'label_mandatory_title'.tr,
                              textEditingController: controller.titleController,
                              onSaved: (value) {
                                controller.title = value;
                              },
                              onValidator: (value) {
                                return controller.validateInput(value);
                              },
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text('title_contact_number_email'.tr,
                                style: CMEDTextUtils.header1TextStyle),
                            CMEDTextField(
                              'title_contact_number_email'.tr,
                              textEditingController: controller.contactEmailController,
                              onSaved: (value) {
                                controller.contactEmail = value;
                              },
                              onValidator: (value) {
                                return controller.validatePhoneEmailNumber(value);
                              },
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text('label_write_your_queries'.tr,
                                style: CMEDTextUtils.header1TextStyle),
                            CMEDTextField(
                              'hint_write_your_queries'.tr,
                              textEditingController: controller.queryController,
                              maxLines: 5,
                              maxLength: 512,
                              onSaved: (value) {
                                controller.message = value;
                              },
                              onValidator: (value) {
                                return controller.validateInput(value);
                              },

                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                child: Row(
                  children: [
                    Expanded(
                        child: CMEDWhiteElevatedButton(
                            'label_send'.tr, () => {
                              controller.postFeedback()
                        }))
                  ],
                ),
              ), Obx(() => Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)))),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset("assets/images/ic_location.svg"),
                          Expanded(
                              child: Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: Text(
                                      'desc_cmed_address'.tr)))
                        ],
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Image.asset('assets/images/img_map.png',width: Get.width,fit: BoxFit.cover,),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 4, right: 4, top: 16, bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                        child: CMEDWhiteElevatedButton(
                            'label_call_us'.tr, () => {
                              Utils.makePhoneCall(Utils.CMED_PHONE_NUMBER),
                        }))
                  ],
                ),
              ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
