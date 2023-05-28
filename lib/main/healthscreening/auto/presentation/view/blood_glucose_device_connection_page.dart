import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/blood_glucose_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bp_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bp_device_connecting_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:cmed_user_app_flutter/widget/device/cmed_device_connection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../utils/color_util.dart';
import 'blood_glucose_device_connecting_page.dart';

class BloodGlucoseDeviceConnectionPage
    extends GetView<BloodGlucoseDeviceConnectionController> {
  static String PATH = '/blood_glucose_device_connection_page';

  @override
  Widget build(BuildContext context) {
    int flag;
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
                  visible: controller.isVisible.isFalse,
                  child: Expanded(
                    child: Center(
                      child: InkWell(
                        onTap: () => {
                          controller.isVisible.value =
                              !controller.isVisible.value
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
                                "assets/images/device/bg_connect_bg_device.svg",
                                semanticsLabel: "label"),
                          ),
                          Obx(
                            () => CMEDDeviceConnectionView(
                                controller.stepTitle.value,
                                controller.stepSubTitle.value,
                              const Icon(Icons.bluetooth, color: CMEDColor.textFieldIconColor,),
                            indicatorIcon: controller.iconTopLeft.value,
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: CMEDWhiteElevatedButton(
                                      "Start",
                                      () => {
                                            Get.toNamed(
                                                BloodGlucoseDeviceConnectingPage
                                                    .PATH)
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
            InkWell(
              child:
                  const Padding(padding: EdgeInsets.all(20), child: Text('Change')),
              onTap: () {
                controller.pressFlag.value++;
                debugPrint("flag ${controller.pressFlag.value}");
                if (controller.pressFlag.value == 2) {
                  controller.stepTitle.value = "Step 1 Connect the glucometer";
                  controller.stepSubTitle.value = "Device Connected";
                  controller.iconTopLeft.value = Icons.abc;
                  controller.iconBotRight.value = Icons.abc;
                  controller.iconCenter?.value = Icons.access_alarm;
                } else if (controller.pressFlag.value == 3) {
                  controller.stepTitle.value = "Step 2 - Insert test strip";
                  controller.stepSubTitle.value =
                      "If it's not responding, remove and reinsert";
                  controller.iconTopLeft.value = Icons.safety_check;
                  controller.iconBotRight.value = Icons.dangerous;
                  controller.iconCenter?.value = null;
                }

                /*    else if(controller.pressFlag.value==4){
                  controller.stepTitle.value = "Step 2 - Insert test strip";
                  controller.stepSubTitle.value = "Strip Found";
                  controller.iconTopLeft.value = null;
                  controller.iconBotRight.value = null;
                  controller.iconCenter.value = Icons.face_2_rounded;
                }*/
              },
            ),
            //AnimatedContainer(duration:Duration(milliseconds : 30000),decoration: BoxDecoration(),)
          ],
        ),
      ),
    );
  }
}
