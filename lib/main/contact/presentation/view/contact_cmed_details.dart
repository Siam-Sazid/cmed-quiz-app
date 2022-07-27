import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/contact_cmed_details_controller.dart';

class ContactCMED extends GetView<ContactCMEDController> {
  static String PATH = '/contact_cmed';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CMEDHeaderWithBack(
                'contact_cmed'.tr,
                UserDTO(),
                onClickAction: () => {
                  debugPrint('contact_cmed'.tr),
                },
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'label_title'.tr,
                              style: CMEDTextUtils.header1TextStyle,
                            ),
                            CMEDTextField(
                              'label_title'.tr,
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text('title_contact_number_email'.tr,
                                style: CMEDTextUtils.header1TextStyle),
                            CMEDTextField(
                              'hint_contact_number_email'.tr,
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text('label_write_your_queries'.tr,
                                style: CMEDTextUtils.header1TextStyle),
                            CMEDTextField(
                              'label_write_your_queries'.tr,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                      child: Row(
                        children: [
                          Expanded(
                              child: CMEDWhiteElevatedButton(
                                  'label_send'.tr, () => {}))
                        ],
                      ),
                    ),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset("assets/images/ic_location.svg"),
                                const Expanded(
                                    child: Padding(
                                        padding: EdgeInsets.only(left: 8),
                                        child: Text(
                                            "House# 460, 4Th Floor, Road#31, New DOHS, Mohakhali, Dhaka-1206.")))
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Image.asset('assets/images/img_map.png'),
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
                                  'label_call_us'.tr, () => {}))
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
