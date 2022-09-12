import 'package:cmed_user_app_flutter/main/address/presentation/controller/address_details_controller.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/drawer/read_only_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../widget/cmed_white_elevated_button.dart';

class AddressDetailsPage extends GetView<AddressDetailsController> {
  static String PATH = '/address_details_page';

  AddressDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return  Scaffold(

      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              CMEDHeaderWithBackWithOutUserName(
                'label_address'.tr,
                onClickAction: () => {

                },
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 16,
                        ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: Text(
                            'label_division'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: ReadOnlyTextField(
                           controller.address.value.addressDetails?.division?.nameEn??'label_select'.tr,
                            onSaved: (value) {

                            },
                            onValidator: (value) {

                            },
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: Text(
                            'label_district'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: ReadOnlyTextField(
                            controller.address.value.addressDetails?.district?.nameEn ?? 'label_select'.tr,
                            onSaved: (value) {

                            },
                            onValidator: (value) {

                            },
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: Text(
                            'label_upazila_thana'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: ReadOnlyTextField(
                            controller.address.value.addressDetails?.upazila?.nameEn ??'label_select'.tr,
                            onSaved: (value) {

                            },
                            onValidator: (value) {

                            },
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 4),
                          child: Text(
                            'label_union_ward'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: ReadOnlyTextField(
                            controller.address.value.addressDetails?.union?.nameEn ??'label_select'.tr,
                            onSaved: (value) {

                            },
                            onValidator: (value) {

                            },
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 4),
                          child: Text(
                            'label_details'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 4),
                          child: ReadOnlyTextField(
                            controller.address.value.addressDetails?.getShowAbleAddress()??'label_select'.tr,
                            onSaved: (value) {

                            },
                            onValidator: (value) {

                            },
                          ),
                        ),


                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
                child: Stack(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CMEDWhiteElevatedButton(
                            'label_save'.tr,
                                () => {


                              //
                            },
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}