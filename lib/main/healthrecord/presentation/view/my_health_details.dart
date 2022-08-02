import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../controller/my_health_details_controller.dart';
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
