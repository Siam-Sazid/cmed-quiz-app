import 'package:cmed_user_app_flutter/main/home/presentation/controller/home_controller.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/view/item_service_card.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_without_back.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/ads/cmed_available_doctor_ads.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../../widget/cmed_text_field.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../healthscreening/presentation/view/item_measurement_card.dart';
import 'item_doctor_card.dart';
import 'item_home_header_card.dart';

class HomePage extends GetView<HomeController> {
  static String PATH = '/home_page';

  HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
        children :[
        CMEDHeaderWithoutBack(
          UserDTO(fullName: "Eram Noor",contactNumber: "01625264703"),
          onClickAction: () => {
            debugPrint("Family member  from  Health Screening")
          },
          notificationCount: 9,

        ),
          const SizedBox(
            height: 4.0,
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.center,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: <Widget>[
                          ItemHomeHeaderCard(
                            "Age",
                            "assets/images/home/ic_gender.svg",
                            "assets/images/home/circle_for_profile.svg",
                            subTitle: '28Y 3M 20D',
                          ),
                          ItemHomeHeaderCard(
                            "Blood Group",
                            "assets/images/home/ic_blood_group.svg",
                            "assets/images/home/blood_circle.svg",
                            subTitle: 'A+',
                          ),
                          ItemHomeHeaderCard(
                            "Pregnancy",
                            "assets/images/home/ic_pregnant.svg",
                            "assets/images/home/pregnancy_circle.svg",
                            subTitle: 'Yes',
                          ),

                          ItemHomeHeaderCard(
                            "Diabetes",
                            "assets/images/home/ic_diabetes.svg",
                            "assets/images/home/d_circle.svg",
                            subTitle: 'Yes',
                          ),
                          ItemHomeHeaderCard(
                            "Hypertensive",
                            "assets/images/home/ic_hypertensive.svg",
                            "assets/images/home/h_circle.svg",
                            subTitle: 'Yes',
                          ),
                        ],



                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 16.0,
                  ),
                  Row(
                    children: const [
                      Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text("Services",
                            style: TextStyle(
                              fontSize: 16.0,
                              color: CMEDColor.blackColor,
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 16.0,
                  ),

                  SizedBox(
                    height: 280.0,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: GridView(
                        shrinkWrap: false,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,

                        ),
                        children: [
                          ItemServiceCard(
                            'Call a Doctor',
                            "assets/images/home/home_call_a_doctor.svg",
                            subTitle: '(24/7)',
                            onClickAction: () => {

                            },
                          ),
                          ItemServiceCard(
                            'Health',
                            "assets/images/home/home_health_records.svg",
                            subTitle: 'Records',
                            onClickAction: () => {
                              // debugPrint("ItemHealthRecordHome click"),

                            },
                          ),
                          ItemServiceCard(
                            'Health',
                            "assets/images/home/home_health_screening.svg",
                            subTitle: 'Screening',
                            onClickAction: () => {
                              // debugPrint("ItemHealthRecordHome click"),

                            },
                          ),
                          ItemServiceCard(
                            'Payment',
                            "assets/images/home/home_payment.svg",
                            onClickAction: () => {
                              // debugPrint("ItemHealthRecordHome click"),

                            },
                          ),
                          ItemServiceCard(
                              'Search',
                              "assets/images/home/home_search.svg",
                              onClickAction: () => {
                                // debugPrint("ItemHealthRecordHome click"),

                              }),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 16.0,
                  ),
                  Row(
                    children: const [
                      Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text("Doctors In Our Platform",
                            style: TextStyle(
                              fontSize: 16.0,
                              color: CMEDColor.blackColor,
                              fontWeight: FontWeight.bold,
                            )),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:  <Widget>[
                          ItemDoctorCard(
                            "Age",
                            "assets/images/home/ic_gender.svg",
                            subTitle: '28Y 3M 20D',
                          ),
                          ItemDoctorCard(
                            "Age",
                            "assets/images/home/ic_gender.svg",
                            subTitle: '28Y 3M 20D',
                          ),

                          ItemDoctorCard(
                            "Age",
                            "assets/images/home/ic_gender.svg",
                            subTitle: '28Y 3M 20D',
                          ),
                          ItemDoctorCard(
                            "Age",
                            "assets/images/home/ic_gender.svg",
                            subTitle: '28Y 3M 20D',
                          ),
                          ItemDoctorCard(
                            "Age",
                            "assets/images/home/ic_gender.svg",
                            subTitle: '28Y 3M 20D',
                          ),
                        ],



                      ),
                    ),
                  ),
                ],

              ),
            ),
          ),

          

        ],

        ),

      ),
    );
  }
}