import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bp_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';

class BpDeviceConnectionPage extends GetView<BpDeviceConnectionController> {
  static String PATH = '/bp_device_connection_page';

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
                                "assets/images/device/bg_device_blutooth_connected.svg",
                                semanticsLabel: "label"),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      //set border radius more than 50% of height and width to make circle
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                                child: Container(
                                                    color: CMEDColor
                                                        .colorGreenLight,
                                                    child: const Padding(
                                                      padding:
                                                          EdgeInsets.only(
                                                              top: 20,
                                                              bottom: 20),
                                                      child: Text(
                                                          "Wear The cuffs properly",
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                              fontSize: 20.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: CMEDColor
                                                                  .primaryColor)),
                                                    )))
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 10,
                                              left: 20,
                                              right: 20,
                                              bottom: 30),
                                          child: Row(
                                            children: [
                                              Container(
                                                width: 40,
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: const [
                                                        Icon(
                                                          Icons.check_circle,
                                                          color: CMEDColor
                                                              .textFieldIconColor,
                                                        )
                                                      ],
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: const [
                                                        /* SvgPicture.asset(
                                                            "assets/images/device/ic_bluetooth.svg",
                                                            semanticsLabel:"label"
                                                        ),*/
                                                        Icon(
                                                          Icons.bluetooth,
                                                          color: CMEDColor
                                                              .textFieldIconColor,
                                                          size: 40,
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                              const Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets
                                                          .symmetric(
                                                      vertical: 20,
                                                      horizontal: 10),
                                                  child: Center(
                                                    child: Text(
                                                      'Your device is connected and ready to work ',
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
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
                                            CMEDToastUtils.showSuccessToast(
                                                "success")
                                          }),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
