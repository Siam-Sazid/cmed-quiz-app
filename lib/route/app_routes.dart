import 'package:cmed_user_app_flutter/main/address/bindings/address_details_binding.dart';
import 'package:cmed_user_app_flutter/main/article/binding/article_list_binding.dart';
import 'package:cmed_user_app_flutter/main/article/presentation/view/article_list_page.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/bindings/changed_password_binding.dart';
import 'package:cmed_user_app_flutter/main/auth/login/bindings/login_binding.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/binding/iq_questions_page_binding.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/child_consultants_home_page.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/iq_questions_page.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/iq_table_page.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/result_page.dart';
import 'package:cmed_user_app_flutter/main/contact/presentation/view/contact_cmed_page.dart';
import 'package:cmed_user_app_flutter/main/faq/bindings/faq_list_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/bindings/lab_report_details_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/bindings/my_health_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/bindings/prescription_details_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/bindings/prescription_list_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/bindings/screening_reeport_list_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/bindings/screening_report_details_binding.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/health_record_home_page.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_details.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_list.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/my_health.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/screening_report_details.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/blood_glucose_auto_select_time_period_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/blood_glucose_device_connection_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/bmi_auto_input_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/bmi_device_connection_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/bp_device_connection_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/ecg_device_connection_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/oxygen_saturation_device_connection_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/blood_glucose_auto_select_time_period_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/blood_glucose_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bmi_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bp_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/ecg_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/oxygen_saturation_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/manual/presentation/view/bscan_input_page.dart';
import 'package:cmed_user_app_flutter/main/image/full_image_binding.dart';
import 'package:cmed_user_app_flutter/main/image/full_image_view.dart';
import 'package:cmed_user_app_flutter/main/notification/bindings/notification_details_binding.dart';
import 'package:cmed_user_app_flutter/main/notification/presentation/view/notification_details.dart';
import 'package:cmed_user_app_flutter/main/notification/presentation/view/notification_list.dart';
import 'package:cmed_user_app_flutter/main/settings/presentation/view/settings_page.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jwt_decode/jwt_decode.dart';

import '../main/address/presentation/view/address_details_page.dart';
import '../main/article/binding/article_details_binding.dart';
import '../main/article/presentation/view/article_details_page.dart';
import '../main/auth/forgot-password/bindings/forgot_password_binding.dart';
import '../main/auth/forgot-password/bindings/reset_password_binding.dart';
import '../main/auth/forgot-password/bindings/verification_code_binding.dart';
import '../main/auth/forgot-password/presentation/view/changed_password_page.dart';
import '../main/auth/forgot-password/presentation/view/forgot_password_page.dart';
import '../main/auth/forgot-password/presentation/view/reset_password_page.dart';
import '../main/auth/forgot-password/presentation/view/verification_code_page.dart';
import '../main/auth/login/presentation/view/login_page.dart';
import '../main/auth/privacy-policy/presentation/view/privacy_policy_page.dart';
import '../main/auth/signup/bindings/sign_up_binding.dart';
import '../main/auth/signup/presentation/view/sign_up_page.dart';
import '../main/contact/bindings/contact_cmed_binding.dart';
import '../main/familymember/addfamilymember/bindings/add_family_member_binding.dart';
import '../main/familymember/addfamilymember/otp/bindings/family_member_otp_verification_code_binding.dart';
import '../main/familymember/addfamilymember/otp/presentation/view/family_member_otp_verification_code_page.dart';
import '../main/familymember/addfamilymember/presentation/view/add_family_member_approval_code_page.dart';
import '../main/familymember/addfamilymember/presentation/view/add_family_member_page.dart';
import '../main/familymember/addfamilymember/registerfamilymember/bindings/register_family_member_binding.dart';
import '../main/familymember/addfamilymember/registerfamilymember/presentation/view/register_family_member_page.dart';
import '../main/familymember/managefamilymember/bindings/edit_family_member_binding.dart';
import '../main/familymember/managefamilymember/bindings/manage_family_member_binding.dart';
import '../main/familymember/managefamilymember/presentation/view/edit_family_member_page.dart';
import '../main/familymember/managefamilymember/presentation/view/manage_family_member_page.dart';
import '../main/faq/presentation/view/faq_list.dart';
import '../main/healthrecord/bindings/health_record_home_binding.dart';
import '../main/healthrecord/bindings/lab_report_list_binding.dart';
import '../main/healthrecord/bindings/my_health_details_binding.dart';
import '../main/healthrecord/bindings/screening_report_ecg_details_binding.dart';
import '../main/healthrecord/bindings/screening_report_gmp_details_binding.dart';
import '../main/healthrecord/presentation/view/my_health_details.dart';
import '../main/healthrecord/presentation/view/prescription_details.dart';
import '../main/healthrecord/presentation/view/prescription_list.dart';
import '../main/healthrecord/presentation/view/screening_report_ecg_details.dart';
import '../main/healthrecord/presentation/view/screening_report_gmp_details.dart';
import '../main/healthrecord/presentation/view/screening_report_list.dart';
import '../main/healthrecord/presentation/view/screening_report_result_details.dart';
import '../main/healthscreening/auto/presentation/view/bmi_height_input_page.dart';
import '../main/healthscreening/manual/binding/blood_glucose_input_binding.dart';
import '../main/healthscreening/manual/binding/blood_glucose_select_time_period_binding.dart';
import '../main/healthscreening/manual/binding/bmi_input_binding.dart';
import '../main/healthscreening/manual/binding/bp_input_binding.dart';
import '../main/healthscreening/manual/binding/bscan_input_binding.dart';
import '../main/healthscreening/manual/binding/measurement_selected_options_binding.dart';
import '../main/healthscreening/manual/binding/gmp_input_binding.dart';
import '../main/healthscreening/manual/binding/measurement_selected_options_device_binding.dart';
import '../main/healthscreening/manual/binding/oxygen_saturation_input_binding.dart';
import '../main/healthscreening/manual/binding/screening_report_home_binding.dart';
import '../main/healthscreening/manual/binding/temp_input_binding.dart';
import '../main/healthscreening/manual/presentation/view/blood_glucose_input_page.dart';
import '../main/healthscreening/manual/presentation/view/blood_glucose_select_time_period_page.dart';
import '../main/healthscreening/manual/presentation/view/bmi_input_page.dart';
import '../main/healthscreening/manual/presentation/view/bp_input_page.dart';
import '../main/healthscreening/manual/presentation/view/gmp_input_page.dart';
import '../main/healthscreening/manual/presentation/view/measurement_selected_options_device_page.dart';
import '../main/healthscreening/manual/presentation/view/measurement_selected_options_page.dart';
import '../main/healthscreening/manual/presentation/view/oxygen_saturation_input_page.dart';
import '../main/healthscreening/manual/presentation/view/screening_report_home_page.dart';
import '../main/healthscreening/manual/presentation/view/temp_input_page.dart';
import '../main/healthscreening/manual/result/presentation/view/measurement_result_page.dart';
import '../main/home/bindings/home_binding.dart';
import '../main/home/presentation/view/home_page.dart';
import '../main/intro/presentation/view/intro_page.dart';
import '../main/notification/bindings/notification_list_binding.dart';
import '../main/payment/presentation/view/payment_page.dart';
import '../main/profile/binding/profile_tab_holder_binding.dart';
import '../main/profile/presentation/view/profile_tab_holder.dart';
import '../main/search/binding/search_list_binding.dart';
import '../main/search/presentation/view/search_home_page.dart';
import '../main/search/presentation/view/search_list_page.dart';
import '../main/settings/bindings/settings_binding.dart';
import '../main/settings/presentation/view/delete_account.dart';
import '../prefkey/pref_key.dart';

class AppRoutes {
  GetStorage pref = GetStorage();

  bool isAuthenticated() {
    return (pref.read(PrefKey.keyAccessToken) != null && (pref.read(PrefKey.keyIsLoggedIn) ?? false) && !Jwt.isExpired(pref.read(PrefKey.keyAccessToken) ?? ''));
  }

  bool isOnBoardDone() {
    return (pref.read(PrefKey.keyIsOnboardComplete) != null && (pref.read(PrefKey.keyIsOnboardComplete) ?? false));
  }

  List<GetPage>? getPages() {
    List<GetPage>? list = [];
    // list.add(GetPage(name: '/', binding:isAuthenticated() ? HomeBinding(): null, page: () => isAuthenticated() ? HomePage() : IntroPage()));
    list.add(GetPage(
        name: '/',
        binding: isAuthenticated() ? HomeBinding() : LoginBinding(),
        page: () => isAuthenticated()
            ? HomePage()
            : isOnBoardDone()
                ? LoginPage()
                : const IntroPage()));
    list.add(GetPage(name: HomePage.PATH, binding: HomeBinding(), page: () => HomePage()));
    list.add(GetPage(name: LoginPage.PATH, binding: LoginBinding(), page: () => LoginPage()));
    list.add(GetPage(
      name: SignUpPage.PATH,
      binding: SignUpBinding(),
      page: () => SignUpPage(),
    ));
    list.add(GetPage(name: ForgotPasswordPage.PATH, binding: ForgotPasswordBinding(), page: () => ForgotPasswordPage()));
    list.add(GetPage(name: ResetPasswordPage.PATH, binding: ResetPasswordBinding(), page: () => ResetPasswordPage()));
    list.add(GetPage(name: VerificationCodePage.PATH, binding: VerificationCodeBinding(), page: () => VerificationCodePage()));
    list.add(GetPage(name: ChangedPasswordPage.PATH, binding: ChangedPasswordBinding(), page: () => ChangedPasswordPage()));
    list.add(GetPage(name: PaymentPage.PATH, page: () => PaymentPage()));
    list.add(GetPage(name: AddFamilyMemberPage.PATH, binding: AddFamilyMemberBinding(), page: () => AddFamilyMemberPage()));
    list.add(GetPage(name: FamilyMemebrOtpVerificationCodePage.PATH, binding: FamilyMemberOtpVerificationCodeBinding(), page: () => FamilyMemebrOtpVerificationCodePage()));
    list.add(GetPage(name: RegisterFamilyMemberPage.PATH, binding: RegisterFamilyMemberBinding(), page: () => RegisterFamilyMemberPage()));
    list.add(GetPage(name: AddFamilyMemberApprovalCodePage.PATH, page: () => AddFamilyMemberApprovalCodePage()));
    list.add(GetPage(name: ManageFamilyMemberPage.PATH, binding: ManageFamilyMemberBinding(), page: () => ManageFamilyMemberPage()));
    list.add(GetPage(name: EditFamilyMemberPage.PATH, binding: EditFamilyMemberBinding(), page: () => EditFamilyMemberPage()));
   // list.add(GetPage(name: ScreeningReportHomePage.PATH, binding: ScreeningReportHomeBinding(), page: () => ScreeningReportHomePage()));
   // list.add(GetPage(name: MeasurementSelectedOptionsPage.PATH, binding: MeasurementSelectedOptionsBinding(), page: () => MeasurementSelectedOptionsPage()));
    list.add(GetPage(name: MeasurementSelectedOptionsDevicePage.PATH, binding: MeasurementSelectedOptionsDeviceBinding(), page: () => MeasurementSelectedOptionsDevicePage()));
    list.add(GetPage(name: BpDeviceConnectionPage.PATH, binding: BpDeviceConnectionBinding(), page: () => BpDeviceConnectionPage()));
  //  list.add(GetPage(name: EcgDeviceConnectionPage.PATH, binding: EcgDeviceConnectionBinding(), page: () => EcgDeviceConnectionPage()));
    list.add(GetPage(name: BmiHeightInputPage.PATH, binding: BMIAutoInputBinding(), page: () => BmiHeightInputPage()));
    list.add(GetPage(name: BpInputPage.PATH, binding: BpInputBinding(), page: () => BpInputPage()));
    list.add(GetPage(name: BloodGlucoseSelectTimePeriodPage.PATH, binding: BloodGlucoseSelectTimePeriodBinding(), page: () => BloodGlucoseSelectTimePeriodPage()));
    list.add(GetPage(name: BloodGlucoseInputPage.PATH, binding: BloodGlucoseInputBinding(), page: () => BloodGlucoseInputPage()));
    list.add(GetPage(name: BloodGlucoseAutoSelectTimePeriodPage.PATH, binding: BloodGlucoseAutoSelectTimePeriodBinding(), page: () => BloodGlucoseAutoSelectTimePeriodPage()));
    list.add(GetPage(name: BloodGlucoseDeviceConnectionPage.PATH, binding: BloodGlucoseDeviceConnectionBinding(), page: () => BloodGlucoseDeviceConnectionPage()));
    list.add(GetPage(name: OxygenSaturationInputPage.PATH, binding: OxygenSaturationInputBinding(), page: () => OxygenSaturationInputPage()));
    list.add(GetPage(name: OxygenSaturationDeviceConnectionPage.PATH, binding: OxygenSaturationDeviceConnectionBinding(), page: () => OxygenSaturationDeviceConnectionPage()));
    list.add(GetPage(name: BmiDeviceConnectionPage.PATH, binding: BmiDeviceConnectionBinding(), page: () => BmiDeviceConnectionPage()));
    list.add(GetPage(name: TempInputPage.PATH, binding: TempInputBinding(), page: () => TempInputPage()));
    list.add(GetPage(name: BmiInputPage.PATH, binding: BmiInputBinding(), page: () => BmiInputPage()));
    list.add(GetPage(name: GmpInputPage.PATH, binding: GmpInputBinding(), page: () => GmpInputPage()));
   // list.add(GetPage(name: MeasurementResultPage.PATH, page: () => MeasurementResultPage()));
    list.add(GetPage(name: SearchHomePage.PATH, page: () => SearchHomePage()));
    list.add(GetPage(name: SearchListPage.PATH, binding: SearchListBinding(), page: () => SearchListPage()));
    list.add(GetPage(name: ArticleListPage.PATH, binding: ArticleListBinding(), page: () => ArticleListPage()));
    list.add(GetPage(name: ArticleDetailsPage.PATH, binding: ArticleDetailsBinding(), page: () => ArticleDetailsPage()));

   // list.add(GetPage(name: HealthRecordHomePage.PATH, binding: HealthRecordHomeBinding(), page: () => HealthRecordHomePage()));
   // list.add(GetPage(name: PrescriptionList.PATH, binding: PrescriptionListBinding(), page: () => PrescriptionList()));
   // list.add(GetPage(name: PrescriptionDetails.PATH, binding: PrescriptionDetailsBinding(), page: () => PrescriptionDetails()));

    list.add(GetPage(name: LabReportList.PATH, binding: LabReportListBinding(), page: () => LabReportList()));
    //list.add(GetPage(name: LabReportDetails.PATH, binding: LabReportDetailsBinding(), page: () => LabReportDetails()));

   // list.add(GetPage(name: ScreeningReportList.PATH, binding: ScreeningReportListBinding(), page: () => ScreeningReportList()));
   // list.add(GetPage(name: ScreeningReportDetails.PATH, binding: ScreeningReportDetailsBinding(), page: () => ScreeningReportDetails()));
   // list.add(GetPage(name: ScreeningReportGmpDetails.PATH, binding: ScreeningReportGmpDetailsBinding(), page: () => ScreeningReportGmpDetails()));
   // list.add(GetPage(name: ScreeningReportECGDetails.PATH, binding: ScreeningReportECGDetailsBinding(), page: () => ScreeningReportECGDetails()));
   // list.add(GetPage(name: ScreeningReportResultDetails.PATH, binding: ScreeningReportDetailsBinding(), page: () => ScreeningReportResultDetails()));

    list.add(GetPage(name: MyHealth.PATH, binding: MyHealthBinding(), page: () => MyHealth()));
    list.add(GetPage(name: MyHealthDetails.PATH, binding: MyHealthDetailsBinding(), page: () => MyHealthDetails()));

    list.add(GetPage(name: NotificationList.PATH, binding: NotificationListBinding(), page: () => NotificationList()));
    list.add(GetPage(name: NotificationDetails.PATH, binding: NotificationDetailsBinding(), page: () => NotificationDetails()));

    list.add(GetPage(name: FaqList.PATH, binding: FaqListBinding(), page: () => FaqList()));

    list.add(GetPage(name: ContactCMEDPage.PATH, binding: ContactCMEDBinding(), page: () => ContactCMEDPage()));

    list.add(GetPage(name: SettingsPage.PATH, binding: SettingsBinding(), page: () => SettingsPage()));
    list.add(GetPage(name: ProfileTabHolderPage.PATH, binding: ProfileTabBinding(), page: () => ProfileTabHolderPage()));

    list.add(GetPage(name: DeleteAccount.PATH, binding: SettingsBinding(), page: () => DeleteAccount()));
    list.add(GetPage(name: AddressDetailsPage.PATH, binding: AddressDetailsBinding(), page: () => AddressDetailsPage()));
    list.add(GetPage(name: FullImageView.PATH, binding: FullImageBinding(), page: () => FullImageView()));

    list.add(GetPage(name: BScanInputPage.PATH, binding: BScanInputBinding(), page: () => BScanInputPage()));

    //privacy policy
    list.add(GetPage(name: PrivacyPolicyPage.PATH, page: () => PrivacyPolicyPage()));
    //my part
    list.add(GetPage(name: ChildConsultantHomePage.PATH, page: () => ChildConsultantHomePage()));
    list.add(GetPage(name: IqQuestionsPage.PATH,binding: IqQuestionsBinding(), page: () => IqQuestionsPage()));
    list.add(GetPage(name: ResultPage.PATH, page: () => ResultPage()));
    list.add(GetPage(name: IqTablePage.PATH, page: () => IqTablePage()));


    return list;
  }
}
