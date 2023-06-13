
import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/enum/file_upload_enum.dart';

class AllUrl {
  static String clientId = "client_id";
  static String clientSecret = "client_secret";

  static String getLoginUrl(String userName, String password,
      {String? language = 'en'}) {
    return "oauth/token?grant_type=password&client_id=$clientId&client_secret=$clientSecret&lang=${language ?? 'en'}&username=$userName&password=$password";
  }

  static changePassword(String currentPassword,String newPassword){
    return "api/v6/change-password?current_password=$currentPassword&new_password=$newPassword";
  }
  static resetPassword(String password, String token ,String username){
    return "api/v6/reset-password?password=$password&token=$token&username=$username";
  }

  /*static String getProfileUrl(){
    return "api/v6/profiles/me";
  }*/

  /*static String getProfileByUserIdUrl(int? userId){
    return "api/v6/user/$userId/profiles";
  }
  static String getUpdateProfileUrl(int? id){
    return "api/v6/user/$id/profiles";
  }*/

  static String getCustomProfileByUserIdUrl(int? userId){
    return "api/v6/user/$userId/profiles-custom";
  }

  static String getReferStatusUrl({int? userId}){
    return "api/v1/refer-status/${userId}";
  }


  static String getCancelAgreementWithBkashUrl({int? agentId, String? agreementId}){
    //return "api/v1/agent/cancel/agreement/with/bkash?agent_id=$agentId&agreement_id=$agreementId";
    return "api/v1/agent/cancel/agreement/with/bkash?agent_id=56494&agreement_id=$agreementId";
  }

  static String getMakeAgreementWithBkashUrl({int? userId, String? serviceName, String? phoneNumber}){
    print("api/v1/user/make/payment/with/bkash?user_id=$userId&service_name=$serviceName&payer_reference=$phoneNumber");
    return "api/v1/user/make/payment/with/bkash?user_id=$userId&service_name=$serviceName&payer_reference=$phoneNumber";
  }

  static String getMakePaymentWithBkashUrl({int? userId, String? serviceName, int?  merchantInvoiceNumber, String? callType, String? meetingLink}){
    return "api/v1/user/make/payment/with/bkash?user_id=$userId&service_name=$serviceName&merchant_invoice_number=$merchantInvoiceNumber&call_type=$callType&meeting_link=$meetingLink";
  }

  static String getSignUpUrl(String token) {
    return "api/v6/register?token=$token";
  }

  static String getOTP(String identity){
    return "api/v6/register/verify?identity=$identity";
  }

  static String getOTPVerify(String userName,String identity,){
    return "api/v6/validate-token?username=$userName&token=$identity";
  }

  static String getForgotPasswordOTP(String identity){
    return "api/v6/reset-password?username=$identity";
  }



  static String getFamilyMemberOTP(String userName,String identity){
    return "api/v6/members/$userName/get-add-family-member-otp?phone=$identity";
  }

  static String registerFamilyMember(){
    return "api/v6/members";
  }

  static String getAvailableDoctorListUrl() {
    return "api/v1/doctor";
  }

  static String getCmedVideoAdsListUrl(int page,int size) {
    return "api/v1/remote/config?app_name=USER_APP&page=$page&size=$size";
  }

  static String getScreeningReportListUrl() {
    return "screening_reports";
  }

  static String getScreeningReportUrl(screeningReportId) {
    return "screening_report";
  }

  static String getSearchResultListUrl() {
    return "search";
  }

  static String getImageUploadUrl() {
    return "api/v6/images";
  }

  /// Notification Url starts here

  static String sendFCMTokenUrl(String fcmToken) {
    return "api/v6/firebase/token?&token=$fcmToken";
  }

  static String getNotificationListUrl(int userId, int page, int size, {bool showAvgSpendTime = true, sort = 'id', order = 'desc'}) {
    return "api/v1/push-notification/user/$userId?&page=$page&showAvgSpendTime=$showAvgSpendTime&size=$size&sort=$sort&order=$order";
  }

  static String getNotificationUrl(int id, int userId, {bool showAvgSpendTime = true}) {
    return "api/v1/push-notification/$id/user?showAvgSpendTime=$showAvgSpendTime&userId=$userId";
  }

  static String getUnseenNotificationCount(int userId) {
    return "api/v1/push-notification/user/$userId/count/unviewed";
  }

  static String updateViewStatus(int userId, viewStatus, {bool viewed = true}) {
    return "api/v1/push-notification/user/$userId/viewed?viewed=$viewed$viewStatus";
  }

  //TODO send notification in @Body param
  static String updateNotification(int id, dynamic notification) {
    return "/api/v1/push-notification/$id";
  }

  //TODO send notification in @Body param
  static String updateNotificationAction(int id, dynamic notification) {
    return "/api/v1/push-notification/$id/actions";
  }

  static String updateNotificationCounter(int id, int userId, int clickedAt, {bool click = true}) {
    return "api/v1/push-notification/$id/counters?userId=$userId&click=$click&clickedAt=$clickedAt";
  }

  static String updateReadDuration(int id, int userId, int readDurationSec) {
    return "api/v1/push-notification/$id/read-duration?readDurationSec=$readDurationSec&userId=$userId";
  }

  /// Notification Url ends here

  /// Prescription Url starts here

  static String getPrescriptionListUrl(int userId, int page, int size, {fromDate, toDate, sort = 'desc'}) {
    return "api/v1/prescription/patient/$userId?page=$page&size=$size&from_date=$fromDate&to_date=$toDate&sort=$sort";
  }

  static String getPrescriptionFileUrl(prescriptionId, token) {
    return "api/v1/prescription/email/report/download?prescription_id=$prescriptionId&access_token=$token";
  }

  /// Prescription Url ends here


  /// Lab Report Url starts here

  static String getLabReportListUrl(int userId, int page, int size, String type, {fromDate, toDate, sort = 'desc'}) {
    return "api/v1/lab/report/upload?user_id=$userId&file_type=$type&page=$page&size=$size&from_date=$fromDate&to_date=$toDate&sort=$sort";
  }

  static String getLabReportInBase64Url(int id) {
    return "api/v1/lab/report/upload/view/$id";
  }

  //TODO send multipart as @Part file
  // static String uploadLabReportUrl(dynamic multipart, int userId, String fileType, String? name, String? doctorName, String? facilityName, int prescriptionDate, int? reportDate, String? reportName, String? labName) {
  //   return "/api/v1/lab/report/upload?user_id=$userId&file_type=$fileType&name=$name&doctor_name=$doctorName&facility_name=$facilityName&prescription_date=$prescriptionDate&report_date=$reportDate&report_name=$reportName&lab_name=$labName";
  // }

  static String uploadLabReportUrl(int? userId,{String? name,int? reportDate, String? reportName,String? labName}) {
    return "api/v1/lab/report/upload?user_id=$userId&name=$name&file_type=${FileUploadEnum.LAB_REPORT.name}&report_date=$reportDate&report_name=$reportName&lab_name=$labName";
  }

  static String uploadPrescriptionUrl(int? userId,{String? name,int? prescriptionDate, String? doctorName}) {
    return "api/v1/lab/report/upload?user_id=$userId&name=$name&file_type=${FileUploadEnum.PRESCRIPTION.name}&prescription_date=$prescriptionDate&doctor_name=$doctorName";
  }

  /// Lab Report Url ends here


  /// Measurement Url starts here

  static String getMeasurementsUrl(int userId, int page, int size, {fromDate, toDate, order = ApiConstant.DESC, typeCodes}) {
    return "api/v6/measurements?userId=$userId&page=$page&size=$size&from_date=$fromDate&to_date=$toDate&direction=$order&type_codes=$typeCodes";
  }

  static String getMeasurementsByTypeUrl(int userId, int page, int size, types, {fromDate, toDate,order = ApiConstant.ASC,}) {
    return "api/v6/measurements?userId=$userId&page=$page&size=$size&from_date=$fromDate&to_date=$toDate&direction=$order&type_codes=$types";
  }

  static String getLastMeasurementsUrl(int userId, int page, int size, {fromDate, toDate}) {
    return "api/v6/last/measurements?page=$page&size=$size&user_Id=$userId&from_date=$fromDate&to_date=$toDate";
  }

  static String getMyHealthMeasurementsUrl(int userId, int page, int size) {
    return "api/v6/last/measurements?page=$page&size=$size&user_Id=$userId";
  }

  static String addMeasurementUrl() {
    return "api/v6/measurements";
  }

  //TODO send measurement list in @Body param
  static String addMeasurementsUrl(dynamic measurementList) {
    return "api/v6/measurements/bulk";
  }

  static String getMeasurementReportFileUrl(userId, token, fromDate, toDate, measurementTypeCodes) {
    return "api/v7/measurements/report/download?from_date=$fromDate&measurement_type_code=$measurementTypeCodes&to_date=$toDate&user_id=$userId&access_token=$token";
  }

  /// Measurement Url ends here


  /// FamilyMember Url starts here

  static String getFamilyMemberOtpUrl(String userName, String phone) {
    return "api/v6/members/{username}/get-add-family-member-otp?username=$userName&phone=$phone";
  }

  static String getFamilyMembersUrl(int userId, int page, int size) {
    return "api/v6/members/my-family-members?user_id=$userId&page=$page&size=$size";
  }

  static String getUserByUsernameUrl(String userName) {
    return "api/v6/users/$userName";
  }

  //TODO send familyMember in @Body param
  static String addFamilyMemberUrl() {
    return "api/v6/members";
  }

  //TODO send familyMember in @Body param
  static String updateFamilyMemberUrl(int id) {
    return "api/v6/members/$id";
  }


  /// FamilyMember Url ends here


  /// Feedback Url starts here

  //TODO send feedback in @Body param
  static String sendFeedbackUrl() {
    return "api/v6/feedbacks";
  }

  /// Feedback Url ends here

  /// MasterData Url starts here

  static String getMasterDataUrl() {
    return "api/v6/label-registries";
  }

  /// MasterData Url ends here

  /// Address Url starts here

  static String getDivisionUrl(int page, int size) {
    return "api/v6/divisions?page=$page&size=$size";
  }

  static String getDistrictUrl(int page, int size) {
    return "api/v6/districts?page=$page&size=$size";
  }

  static String getDistrictByDivisionUrl(int divisionId,int page, int size) {
    return "api/v6/district-list/$divisionId?page=$page&size=$size";
  }

  static String getThanaUrl(int page, int size) {
    return "api/v6/upazilas?page=$page&size=$size";
  }

  static String getThanaUrlByDistict(int districtId,int page, int size) {
    return "api/v6/upazilas-list/$districtId?page=$page&size=$size";
  }

  static String getUnionsUrl(int page, int size) {
    return "api/v6/unions?page=$page&size=$size";
  }

  static String getUnionsByThanaUrl(int thanaId,int page, int size) {
    return "api/v6/unions-list/$thanaId?page=$page&size=$size";
  }

  static String getAddressUrl(int id) {
    return "api/v6/addresses/$id";
  }

  static String getSaveAddressUrl() {
    return "api/v6/addresses";
  }

  static String getUpdateAddressUrl(int id) {
    return "api/v6/addresses/$id";
  }

  /// Address Url ends here

  /// WaitingList Url starts here

  static String getWaitingListUrl(int userId, int fromDate, int toDate, int status, int referTo, int page, int size) {
    return "/api/v1/corporate/dhc/doctor/dashboard/patient/waiting?user_id=$userId&from_date=$fromDate&to_date=$toDate&status=$status&refer_to=$referTo&page=$page&size=$size";
  }

  /// WaitingList Url ends here

  /// Referral Url starts here

  static String getReferralsUrl(int userId, int createdBy, int prescriptionId, int page, int size) {
    return "/api/v1/referrals?user_id=$userId&created_by=$createdBy&prescription_id=$prescriptionId&page=$page&size=$size";
  }

  //TODO send address in @Body param
  static String sendReferralUrl() {
    return "api/v1/referrals";
  }

  /// Referral Url ends here

  /// Facility Url starts here

  static String getFacilitiesUrl(String? query, int page, int size) {
    return "api/v6/facility?q=$query&&page=$page&size=$size";
  }

  static String getFacilitiesUrlByType(String? query, String? type, int page, int size) {
    return "api/v6/facility/type?q=$query&type=$type&page=$page&size=$size";
  }

  static String getFacilitiesByDivisionUrl(String? facilityType,int divisionId, int page, int size) {
    return "api/v6/facility/types?division_id=$divisionId&page=$page&size=$size&types=$facilityType";
  }

  static String getFacilitiesByTypeDivisionUrl(String? query, String? facilityType,int divisionId, int page, int size) {
    return "api/v6/facility/types?q=$query&division_id=$divisionId&page=$page&size=$size&types=$facilityType";
  }

  static String getFacilitiesByDistrictUrl(String? facilityType,int districtId, int page, int size) {
    return "api/v6/facility/types?district_id=$districtId&page=$page&size=$size&types=$facilityType";
  }

  static String getFacilitiesByTypeDistrictUrl(String? query, String? facilityType,int districtId, int page, int size) {
    return "api/v6/facility/types?q=$query&district_id=$districtId&page=$page&size=$size&types=$facilityType";
  }

  /// Facility Url ends here

  /// UserActivity Url starts here

  static String sendUserActivityUrl(int? userId) {
    return "api/v1/user-activity?appUserId=$userId";
  }

  /// UserActivity Url ends here

  static String geCompaniesUrl(int? userId) {
    return "api/v6/employees/by/$userId";
  }

  static String getFaqListUrl(userId) {
    return "faq_list";
  }
}
