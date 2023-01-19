import 'package:cmed_user_app_flutter/main/article/presentation/view/article_list_page.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/health_record_home_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/screening_report_home_page.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/controller/home_controller.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/view/item_service_card.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/payment/presentation/view/payment_page.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/search_home_page.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/company_dto.dart';
import 'package:cmed_user_app_flutter/utils/url_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_without_back.dart';
import 'package:cmed_user_app_flutter/widget/drawer/cmed_right_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/date_utils.dart';
import '../../../../widget/ads/cmed_available_doctor_ads.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/dialog/cmed_dialog.dart';
import '../../../familymember/domain/dto/family_member_dto.dart';
import 'item_home_header_card.dart';

class HomePage extends GetView<HomeController> {
  static String PATH = '/home_page';
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        controller.showExitDialog();
        return false;
      },
      child: Scaffold(
        key: scaffoldKey,
        endDrawer: CMEDRightDrawer(),
        body: SafeArea(
          child: Column(
            children: [
              Obx(() {
                return CMEDHeaderWithoutBack(
                  controller.currentSelectedUser.value,
                  onClickAction: () {
                    controller.getFamilyMember(isRefresh: true);
                  },
                  onNavigationClick: () => {
                    if (scaffoldKey.currentState!.isDrawerOpen)
                      scaffoldKey.currentState!.closeEndDrawer()
                    else {
                      scaffoldKey.currentState!.openEndDrawer(),
                      controller.isDrawerLogoVisible.value = false,
                      Future.delayed(const Duration(milliseconds: 300)).then((value) => controller.isDrawerLogoVisible.value = true)
                    }
                  },
                  notificationCount: controller.notificationCount.value,
                );
              }),
              const SizedBox(
                height: 4.0,
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: controller.onRefresh,
                  child: SingleChildScrollView(
                    child: Obx(() => Column(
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
                                      subTitle:
                                          CustomDateUtils.getYearMonthDayFromLong(
                                              controller.currentSelectedUser.value
                                                  .loggedUserProfile?.birthday),
                                    ),
                                    ItemHomeHeaderCard(
                                        "Blood Group",
                                        "assets/images/home/ic_blood_group.svg",
                                        "assets/images/home/blood_circle.svg",
                                        subTitle:
                                            controller.getBloodGroupFromValue()),
                                    Visibility(
                                      visible: (controller.currentSelectedUser.value
                                              .loggedUserProfile?.pregnant ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "Pregnancy",
                                        "assets/images/home/ic_pregnant.svg",
                                        "assets/images/home/pregnancy_circle.svg",
                                        subTitle: (controller
                                                    .currentSelectedUser
                                                    .value
                                                    .loggedUserProfile
                                                    ?.pregnant ??
                                                false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    ItemHomeHeaderCard(
                                      "Diabetes",
                                      "assets/images/home/ic_diabetes.svg",
                                      "assets/images/home/d_circle.svg",
                                      subTitle: (controller
                                                  .currentSelectedUser
                                                  .value
                                                  .loggedUserProfile
                                                  ?.diabetic ??
                                              false)
                                          ? 'Yes'
                                          : 'No',
                                    ),
                                    ItemHomeHeaderCard(
                                      "Hypertension",
                                      "assets/images/home/ic_hypertensive.svg",
                                      "assets/images/home/h_circle.svg",
                                      subTitle: (controller
                                                  .currentSelectedUser
                                                  .value
                                                  .loggedUserProfile
                                                  ?.hypertensive ??
                                              false)
                                          ? 'Yes'
                                          : 'No',
                                    ),
                                    Visibility(
                                      visible: (controller.currentSelectedUser.value
                                          .loggedUserProfile?.hasAsthma ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "Asthma",
                                        "assets/images/home/ic_home_asthma.svg",
                                        "assets/images/home/asthma_circle.svg",
                                        subTitle: (controller
                                            .currentSelectedUser
                                            .value
                                            .loggedUserProfile
                                            ?.hasAsthma ??
                                            false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    Visibility(
                                      visible: (controller.currentSelectedUser.value
                                          .loggedUserProfile?.hasCopd ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "COPD",
                                        "assets/images/home/ic_home_copd.svg",
                                        "assets/images/home/copd_circle.svg",
                                        subTitle: (controller
                                            .currentSelectedUser
                                            .value
                                            .loggedUserProfile
                                            ?.hasCopd ??
                                            false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    Visibility(
                                      visible: (controller
                                          .currentSelectedUser
                                          .value
                                          .loggedUserProfile
                                          ?.hasKidneyDisease ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "CKD",
                                        "assets/images/home/ic_home_ckd.svg",
                                        "assets/images/home/ckd_circle.svg",
                                        subTitle: (controller
                                            .currentSelectedUser
                                            .value
                                            .loggedUserProfile
                                            ?.hasKidneyDisease ??
                                            false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    Visibility(
                                      visible: (controller
                                          .currentSelectedUser
                                          .value
                                          .loggedUserProfile
                                          ?.hasCardiovascularDisease ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "Heart Disease",
                                        "assets/images/home/ic_home_heart_disease.svg",
                                        "assets/images/home/heart_disease_circle.svg",
                                        subTitle: (controller
                                            .currentSelectedUser
                                            .value
                                            .loggedUserProfile
                                            ?.hasCardiovascularDisease ??
                                            false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    Visibility(
                                      visible: (controller.currentSelectedUser.value
                                          .loggedUserProfile?.hadStroke ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "Stroke",
                                        "assets/images/home/ic_home_stroke.svg",
                                        "assets/images/home/stroke_circle.svg",
                                        subTitle: (controller
                                            .currentSelectedUser
                                            .value
                                            .loggedUserProfile
                                            ?.hadStroke ??
                                            false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    Visibility(
                                      visible: (controller.currentSelectedUser.value
                                              .loggedUserProfile?.hasCancer ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "Cancer",
                                        "assets/images/home/ic_home_cancer.svg",
                                        "assets/images/home/cancer_circle.svg",
                                        subTitle: (controller
                                                    .currentSelectedUser
                                                    .value
                                                    .loggedUserProfile
                                                    ?.hasCancer ??
                                                false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
                                    ),
                                    Visibility(
                                      visible: (controller.currentSelectedUser.value
                                              .loggedUserProfile?.disable ??
                                          false),
                                      child: ItemHomeHeaderCard(
                                        "Disability",
                                        "assets/images/home/ic_home_disable.svg",
                                        "assets/images/home/disable_circle.svg",
                                        subTitle: (controller
                                                    .currentSelectedUser
                                                    .value
                                                    .loggedUserProfile
                                                    ?.disable ??
                                                false)
                                            ? 'Yes'
                                            : 'No',
                                      ),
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
                              height: 8.0,
                            ),
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: GridView(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                    ),
                                    children: [
                                      ItemServiceCard(
                                        'Call a Doctor',
                                        "assets/images/home/home_call_a_doctor.svg",
                                        subTitle: '(24/7)',
                                        onClickAction: () => {
                                          controller.getFacilities(),
                                          controller.getCompanies(),
                                          requestCallPermission(),
                                        },
                                      ),
                                      ItemServiceCard(
                                        'Health',
                                        "assets/images/home/home_health_records.svg",
                                        subTitle: 'Records',
                                        onClickAction: () => {
                                          Get.toNamed(HealthRecordHomePage.PATH),
                                          // debugPrint("ItemHealthRecordHome click"),
                                        },
                                      ),
                                      ItemServiceCard(
                                        'Health',
                                        "assets/images/home/home_health_screening.svg",
                                        subTitle: 'Screening',
                                        onClickAction: () => {
                                          Get.toNamed(ScreeningReportHomePage.PATH),
                                        },
                                      ),
                                      ItemServiceCard(
                                        'Payment',
                                        "assets/images/home/home_payment.svg",
                                        onClickAction: () => {
                                          Get.toNamed(PaymentPage.PATH),
                                        },
                                      ),
                                      ItemServiceCard('Search',
                                          "assets/images/home/home_search.svg",
                                          onClickAction: () => {
                                                Get.toNamed(SearchHomePage.PATH),
                                              }),
                                      Stack(
                                        children: [
                                          ItemServiceCard('Family',
                                              "assets/images/familymember/ic_family.svg",
                                              subTitle: 'Member',
                                              onClickAction: () => {
                                                    controller.getFamilyMember(
                                                        isRefresh: true),
                                                  }),
                                          Obx(() {
                                            if (controller
                                                .isFamilyMemberLoadDone.value) {
                                              Future.delayed(Duration.zero,
                                                  () async {
                                                controller.isFamilyMemberLoadDone
                                                    .value = false;
                                                showFamilyMemberList((item) {
                                                  FamilyMember fm = item;
                                                  controller.setSelectedUserDTO(fm.toLoggedUserDTO());
                                                  Get.back();
                                                });
                                              });
                                            }
                                            return Visibility(
                                                visible: controller.isLoading.value,
                                                child: const Center(
                                                    child:
                                                        CircularProgressIndicator()));
                                          }),
                                        ],
                                      ),
                                      ItemServiceCard(
                                        'Article',
                                        "assets/images/article/icon_article.svg",
                                        onClickAction: () => {
                                          Get.toNamed(ArticleListPage.PATH),
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 16.0,
                            ),
                            Obx(
                              () => Visibility(
                                visible: controller.doctorInfoList.isNotEmpty,
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 16.0),
                                      child: Text('label_doctor_in_our_platform'.tr,
                                          style: const TextStyle(
                                            fontSize: 14.0,
                                            color: CMEDColor.blackColor,
                                            fontWeight: FontWeight.w600,
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 0.0,
                            ),
                            Obx(
                              () => Visibility(
                                visible: controller.doctorInfoList.isNotEmpty,
                                child: SizedBox(
                                  height: 240.0,
                                  child: Obx(
                                    () => Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: controller.doctorInfoList.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return AvailableDoctorAds(
                                            controller.doctorInfoList[index],
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 16.0,
                            ),
                            Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 32),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    color: CMEDColor.colorDarkBlue,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        height: 48,
                                      ),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            'label_find_us_now'.tr,
                                            style: const TextStyle(
                                              fontSize: 20.0,
                                              color: CMEDColor.whiteColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 6, left: 2),
                                            width: 48,
                                            height: 2,
                                            decoration: const BoxDecoration(
                                                color: CMEDColor.whiteColor),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            'label_get_in'.tr,
                                            style: const TextStyle(
                                              fontSize: 20.0,
                                              color: CMEDColor.whiteColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            'label_touch'.tr,
                                            style: const TextStyle(
                                              fontSize: 20.0,
                                              color: CMEDColor.primaryColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      Text(
                                        'label_access_to_healthcare'.tr,
                                        style: const TextStyle(
                                          fontSize: 15.0,
                                          color: CMEDColor.whiteColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      // const SizedBox(
                                      //   height: 4,
                                      // ),
                                      // Text(
                                      //   'label_subscribe_to_our_newsletter'.tr,
                                      //   style: const TextStyle(
                                      //     fontSize: 16.0,
                                      //     color: CMEDColor.whiteColor,
                                      //     fontWeight: FontWeight.w600,
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 4,
                                      // ),
                                      // Row(
                                      //   children: [
                                      //     Expanded(
                                      //       child: TextFormField(
                                      //         decoration: InputDecoration(
                                      //           errorMaxLines: 1,
                                      //           contentPadding:
                                      //               const EdgeInsets.symmetric(
                                      //                   horizontal: 8, vertical: 0),
                                      //           border: OutlineInputBorder(
                                      //             borderSide: BorderSide.none,
                                      //             borderRadius:
                                      //                 BorderRadius.circular(4.0),
                                      //           ),
                                      //           fillColor: CMEDColor.whiteColor,
                                      //           filled: true,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //     const SizedBox(
                                      //       width: 16,
                                      //     ),
                                      //     ElevatedButton(
                                      //       onPressed: () {},
                                      //       style: ElevatedButton.styleFrom(
                                      //           primary: CMEDColor.whiteColor,
                                      //           padding: const EdgeInsets.symmetric(
                                      //               vertical: 10, horizontal: 24),
                                      //           side: BorderSide.none),
                                      //       child: Text(
                                      //         'label_submit'.tr,
                                      //         style: const TextStyle(
                                      //             color: CMEDColor.primaryColor,
                                      //             fontWeight: FontWeight.bold,
                                      //             fontSize: 18),
                                      //       ),
                                      //     )
                                      //   ],
                                      // ),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                      SvgPicture.asset(
                                          'assets/images/home/ic_home.svg'),
                                      Text(
                                        'label_address'.tr,
                                        style: const TextStyle(
                                          fontSize: 16.0,
                                          color: CMEDColor.whiteColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          UrlUtils.launchURL(UrlUtils.CMED_MAP_URL);
                                        },
                                        child: Text(
                                          'desc_cmed_address'.tr,
                                          style: const TextStyle(
                                            fontSize: 15.0,
                                            color: CMEDColor.whiteColor,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                      SvgPicture.asset(
                                          'assets/images/home/ic_phone.svg'),
                                      Text(
                                        'label_call_us'.tr,
                                        style: const TextStyle(
                                          fontSize: 16.0,
                                          color: CMEDColor.whiteColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          controller.callCMED();
                                        },
                                        child: Text(
                                          "(+88) ${UrlUtils.CMED_PHONE}",
                                          style: const TextStyle(
                                            fontSize: 15.0,
                                            color: CMEDColor.whiteColor,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                      SvgPicture.asset(
                                          'assets/images/home/ic_email.svg'),
                                      Text(
                                        'label_e_mail_us'.tr,
                                        style: const TextStyle(
                                          fontSize: 16.0,
                                          color: CMEDColor.whiteColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      InkWell(
                                        onTap: (){
                                          UrlUtils.launchEmail(UrlUtils.CMED_EMAIL);
                                        },
                                        child: Text(
                                          UrlUtils.CMED_EMAIL,
                                          style: const TextStyle(
                                            fontSize: 15.0,
                                            color: CMEDColor.whiteColor,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Row(
                                          children: [
                                            const Spacer(),
                                            InkWell(
                                              onTap: () {
                                                UrlUtils.launchURL(
                                                    UrlUtils.CMED_FACEBOOK);
                                              },
                                              child: SvgPicture.asset(
                                                  'assets/images/home/logo_facebook.svg'),
                                            ),
                                            const Spacer(),
                                            InkWell(
                                              onTap: () {
                                                UrlUtils.launchURL(
                                                    UrlUtils.CMED_LINKEDIN);
                                              },
                                              child: SvgPicture.asset(
                                                  'assets/images/home/logo_linkedin.svg'),
                                            ),
                                            const Spacer(),
                                            InkWell(
                                              onTap: () {
                                                UrlUtils.launchURL(
                                                    UrlUtils.CMED_YOUTUBE);
                                              },
                                              child: SvgPicture.asset(
                                                  'assets/images/home/logo_youtube.svg'),
                                            ),
                                            const Spacer(),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const Text(
                                            'Powered By',
                                            style: TextStyle(
                                              fontSize: 16.0,
                                              color: CMEDColor.whiteColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 8,
                                          ),
                                          SvgPicture.asset(
                                              'assets/images/cmed_logo_white_stroke.svg')
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 64),
                                  decoration: BoxDecoration(
                                      color: CMEDColor.whiteColor,
                                      borderRadius: BorderRadius.circular(4.0)),
                                  child: SvgPicture.asset(
                                      height: 48, 'assets/images/logo.svg'),
                                ),
                              ],
                            )
                          ],
                        )),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> requestCallPermission() async {
    final status = await Permission.phone.request();
    if (GetPlatform.isIOS || status == PermissionStatus.granted) {
      CMEDDialogs.showDoubleButtonDialog('label_dialog_call_doctor'.tr,
          centerImageUrl: 'assets/images/img_customer_service.svg',
          onPositiveButtonClick: () => {
                if (controller.isDoNotAskMeAgainSelected() &&
                    controller.isEligibleForTelemedicine.value)
                  {
                    controller.referToTelemedicine(
                        controller.savedCompanyDTO.value.companyUserId ?? 0)
                  }
                else
                  {
                    _referToTelemedicine(),
                  }
              });
    }
  }

  _referToTelemedicine() {
    if (controller.isEligibleForTelemedicine.value) {
      if (controller.isAssignToMultipleCompany.value) {
        CMEDBottomSheetNavigator.openCompanySelectionBottomSheet((data) {
          MasterDataDTO selectedItem = data;
          controller.selectedCompanyDTO.value = CompanyDTO(
              companyUserId: selectedItem.value,
              companyName: selectedItem.labelEn,
              isTelemedicineAllowed: true);

          controller.referToTelemedicine(
              controller.selectedCompanyDTO.value.companyUserId ?? 0);
        }, controller.companyDropdownList);
      } else {
        controller.referToTelemedicine(
            controller.selectedCompanyDTO.value.companyUserId ?? 0);
      }
    } else {
      CMEDDialogs.showSingleButtonDialog(
        "Sorry, this feature is not available for you.",
        centerImageUrl: 'assets/images/img_customer_service.svg',
      );
    }
  }

  void showFamilyMemberList(Function onItemSelect) {
    CMEDBottomSheetNavigator.openFamilyMemberListBottomSheet(
        items: controller.familyMemberList, onItemSelect: onItemSelect);
  }
}
