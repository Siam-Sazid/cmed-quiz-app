import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bp_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/oxygen_saturation_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bp_device_connecting_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/manual/presentation/controller/oxygen_saturation_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:cmed_user_app_flutter/widget/device/cmed_device_connection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';

class OxygenSaturationDeviceConnectionPage extends GetView<OxygenSaturationDeviceConnectionController> {
  static String PATH = '/oxygen_saturation_device_connection_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              'label_connecting_device'.tr,
              onClickAction: () => {
                debugPrint("Family member  from  Health Screening"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Obx(() => Visibility(
                  visible: controller.isVisible.isTrue,
                  child: Expanded(
                    child: Center(
                      child: InkWell(
                        onTap: () => {
                          controller.isVisible.value = !controller.isVisible.value
                        },
                        child: SvgPicture.asset(
                            "assets/images/device/bg_connect_bluetooth.svg",
                            semanticsLabel: "label"),
                      ),
                    ),
                  ),
                )),
            Obx(() => Visibility(
                  visible: controller.isVisible.isTrue,
                  child: Expanded(
                    child: Container(
                      alignment: Alignment.topCenter,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: SvgPicture.asset(
                                "assets/images/device/bg_device_bluetooth_connected.svg",
                                semanticsLabel: "label"
                            ),
                          ),
                          CMEDDeviceConnectionView('Wear the cuffs properly', 'Your device is connected and ready to use',Icon(Icons.bluetooth, color: CMEDColor.textFieldIconColor,)),
                          Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: CMEDWhiteElevatedButton(
                                      "Start",
                                          () => {
                                        //Get.toNamed(BpDeviceConnectionPage.PATH)
                                      }),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
