import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/my_health_controller.dart';
import '../controller/my_health_details_controller.dart';
import 'item_health_status_left.dart';
import 'item_health_status_right.dart';
import 'item_my_health_measurement.dart';

class MyHealthDetails extends GetView<MyHealthDetailsController> {
  static String PATH = '/my_health_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CMEDHeaderWithBack(
                'label_my_health'.tr,
                LoggedUserDTO(),
                onClickAction: () => {
                  debugPrint("My Health"),
                },
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                child: CMEDFromToDatePicker(
                  onClickFromDate: () => {
                    debugPrint("onClickFromDate click"),
                  },
                  onClickToDate: () => {
                    debugPrint("onClickToDate click"),
                  },
                ),

              ),
              const SizedBox(
                height: 8,
              ),
              ItemMyHealthMeasurement(MeasurementDTO(0, "TEMP", "Temperature", "Normal", DateTime.now().millisecondsSinceEpoch, "99.0", "C"))
            ],
          ),
        ),
      ),
    );
  }
}
