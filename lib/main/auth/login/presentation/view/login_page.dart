import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/item_prescription.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/screening_report_home_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_primary_elevated_button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widget/cmed_filtering_and_sort_options.dart';
import '../../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../healthrecord/presentation/view/health_record_home_page.dart';
import '../../../../home/presentation/view/item_home_header_card.dart';

class LoginPage extends GetView<LoginController> {
  static String PATH = '/login_page';

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(10.0),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                Obx(
                  () => Visibility(
                    visible: controller.isLoading.value,
                    child: Container(
                        alignment: Alignment.topCenter,
                        margin: const EdgeInsets.only(top: 20),
                        child: const CircularProgressIndicator()),
                  ),
                ),
                CMEDPrimaryElevatedButton(
                  'Login',
                  () => {
                    Get.toNamed(ScreeningReportHomePage.PATH)
                  },
                  width: 320,
                ),
                const SizedBox(
                  height: 8,
                ),
                CMEDPrimaryElevatedButton(
                  'Health Record',
                  () => {
                    Get.toNamed(HealthRecordHomePage.PATH)
                  },
                  width: 320,
                ),
                const SizedBox(
                  height: 8,
                ),
                CMEDFromToDatePicker(onClickFromDate: ()=>{
                  debugPrint("onClickFromDate click"),
                },),
                const SizedBox(
                  height: 8,
                ),
                CMEDFilteringAndSortOption(onClickSortButton: ()=>{
                  debugPrint("onClickSortButton click"),
                },),
                const SizedBox(
                  height: 8,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.fromLTRB(4.0, 0.0, 4.0, 0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ItemHomeHeaderCard(
                        'Age',
                        "assets/images/home/ic_gender.svg",
                        "assets/images/home/ic_gender.svg",
                        subTitle: '28 Y',
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      ItemHomeHeaderCard(
                        'Blood group',
                        "assets/images/home/ic_blood_group.svg",
                        "assets/images/home/ic_blood_group.svg",
                        subTitle: 'A+',
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      ItemHomeHeaderCard(
                        'Diabetes',
                        "assets/images/home/ic_diabetes.svg",
                        "assets/images/home/ic_diabetes.svg",
                        subTitle: 'Yes',
                      ),

                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),

                ItemPrescription(
                  PrescriptionDTO(patientName: 'Alamgir Hossain Raj ',prescribeDate: DateTime. now(). millisecondsSinceEpoch),
                  onClickAction: () => {
                    debugPrint("ItemPrescription click"),
                  },
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
