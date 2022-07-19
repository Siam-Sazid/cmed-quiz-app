import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../controller/bmi_input_controller.dart';

class BmiInputPage extends GetView<BmiInputController> {
  static String PATH = '/bmi_input_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
              shadowColor: CMEDColor.primaryColor,
              elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(
                        width: 2,
                      ),
                      Expanded(
                          flex: 1,
                          child: Text('label_view_data_from'.tr,
                              style: const TextStyle(
                                  fontSize: 14))),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                          flex: 1,
                          child: Text('label_to'.tr,
                              style: const TextStyle(
                                 fontSize: 14,))),
                    ],
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 1,
                        child: Card(
                          color: CMEDColor.datePickerBgColor,
                          margin: const EdgeInsets.symmetric(horizontal: 0),
                          shadowColor: CMEDColor.cardShadowColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2.0),
                          ),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('label_select_date'.tr,
                                    style: const TextStyle(
                                        color:CMEDColor.textFieldHintColor,fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        flex: 1,
                        child: Card(
                          color: CMEDColor.datePickerBgColor,
                          margin: const EdgeInsets.symmetric(horizontal: 0),
                          shadowColor: CMEDColor.cardShadowColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2.0),
                          ),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('label_select_date'.tr,
                                    style: const TextStyle(
                                        color:CMEDColor.textFieldHintColor,fontSize: 14)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
