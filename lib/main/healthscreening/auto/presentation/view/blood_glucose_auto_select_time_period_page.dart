
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../manual/measurementconstants.dart';
import '../../../manual/presentation/view/blood_glucose_input_page.dart';
import '../controller/blood_glucose_auto_select_time_period_controller.dart';
import 'blood_glucose_device_connection_page.dart';

class BloodGlucoseAutoSelectTimePeriodPage
    extends GetView<BloodGlucoseAutoSelectTimePeriodController> {
  static String PATH = '/blood_glucose_auto_select_time_period_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_blood_glucose'.tr,
              onClickAction: () => {
                debugPrint("Family member  from  Blood Pressure"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Card(
                shadowColor: CMEDColor.primaryColor,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      const SizedBox(
                        height: 4,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0),
                        child: Text(
                          'label_select_time_period'.tr,
                          style: CMEDTextUtils.inputTextLabelStyle,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        children: [
                          Expanded(
                              child: CMEDDropdownWidget(getTimePeriods(),
                                  dropdownTitle: 'label_select_time_period'.tr,
                                  onItemSelected: (data) {
                            controller.selectedItem.value = data;
                          })),
                        ],
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_next'.tr,
                      () => {

                        if (controller.selectedItem.value.id != null)
                          {

                            Get.toNamed(BloodGlucoseDeviceConnectionPage.PATH)

                            /*Get.offNamed(BloodGlucoseInputPage.PATH,
                                arguments: [
                                  {
                                    MeasurementConstant.GLUCOSE_TIME_PERIOD:
                                        controller.selectedItem.value
                                  }
                                ]),*/
                          }
                        else
                          {
                            CMEDToastUtils.showErrorToast(
                                'error_select_time_period'.tr)
                          }
                      },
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

  getTimePeriods() {
    if (int.parse((CustomDateUtils.getYearFromLong(
                controller.selectedUserDTO.value.loggedUserProfile?.birthday)
            .replaceAll("Y", ""))) >
        18) {
      return [
        MasterDataDTO(labelEn: 'Random', labelBn: 'যেকোনো সময়', id: 9),
        MasterDataDTO(labelEn: 'Fasting', labelBn: 'খালি পেটে', id: 10),
        MasterDataDTO(labelEn: 'OGTT', labelBn: 'ওজিটিটি', id: 11)
      ];
    } else {
      return [MasterDataDTO(labelEn: 'Random', labelBn: 'যেকোনো সময়', id: 9)];
    }
  }
}
