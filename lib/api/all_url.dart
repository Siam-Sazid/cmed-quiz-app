class AllUrl {
  static String clientId = "client_id";
  static String clientSecret = "client_secret";

  static String getLoginUrl(String userName, String password,
      {String? language = 'en'}) {
    return "oauth/token?grant_type=password&client_id=$clientId&client_secret=$clientSecret&lang=${language ?? 'en'}&username=$userName&password=$password";
  }

  static String getSignUpUrl() {
    return "sign_up";
  }

  static String getDoctorInfoUpUrl() {
    return "doctor_info";
  }

  static String getCmedAddListUrl() {
    return "cmed_add_list";
  }

  static String getPrescriptionFileUrl(prescriptionId) {
    return "prescription_file";
  }

  static String getLabReportFileUrl(prescriptionId) {
    return "prescription_file";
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

  /// Notification Url starts here

  static String getNotificationListUrl(userId, page, size) {
    return "api/v1/push-notification/user/$userId?&page=$page&size=$size";
  }

  static String getNotificationUrl(id, {showAvgSpendTime = true}) {
    return "/api/v1/push-notification/{id}/user?showAvgSpendTime=$showAvgSpendTime";
  }

  static String getUnseenNotificationCount(userId) {
    return "api/v1/push-notification/user/$userId/count/unviewed";
  }

  static String updateViewStatus(userId, pushNotificationIds, viewed) {
    return "api/v1/push-notification/user/$userId/viewed?pushNotificationId=$pushNotificationIds&viewed=$viewed";
  }

  //TODO send notification in @Body param
  static String updateNotification(id, notification) {
    return "/api/v1/push-notification/$id";
  }

  //TODO send notification in @Body param
  static String updateNotificationAction(id, notification) {
    return "/api/v1/push-notification/$id/actions";
  }

  static String updateNotificationCounter(id, userId, clickedAt, {click = true}) {
    return "/api/v1/push-notification/$id/counters?userId=$userId&click=$click&clickedAt=$clickedAt";
  }

  static String updateReadDuration(id, userId, {showAvgSpendTime = true}) {
    return "/api/v1/push-notification/$id/read-duration?userId=$userId&showAvgSpendTime=$showAvgSpendTime";
  }

  /// Notification Url ends here

  /// Prescription Url starts here

  static String getPrescriptionListUrl(userId, page, size) {
    return "/api/v1/prescription/patient/$userId?&page=$page&size=$size";
  }

  /// Prescription Url ends here


  /// Lab Report Url starts here

  static String getLabReportListUrl(userId, page, size) {
    return "api/v1/lab/report/upload?user_id=$userId&page=$page&size=$size";
  }

  static String getLabReportInBase64Url(id) {
    return "/api/v1/lab/report/upload/view/$id";
  }

  //TODO send multipart as @Part file
  static String uploadLabReportUrl(multipart, userId, fileType, name, doctorName, facilityName, prescriptionDate, reportDate, reportName, labName) {
    return "/api/v1/lab/report/upload?user_id=$userId&file_type=$fileType&name=$name&doctor_name=$doctorName&facility_name=$facilityName&prescription_date=$prescriptionDate&report_date=$reportDate&report_name=$reportName&lab_name=$labName";
  }

  /// Lab Report Url ends here


  /// Measurement Url starts here

  static String getMeasurementsUrl(userId, page, size) {
    return "api/v6/measurements?userId=$userId&page=$page&size=$size";
  }

  //TODO send measurement in @Body param
  static String addMeasurementUrl(measurement) {
    return "api/v6/measurements";
  }

  //TODO send measurement list in @Body param
  static String addMeasurementsUrl(measurementList) {
    return "api/v6/measurements/bulk";
  }

  /// Measurement Url ends here


  /// FamilyMember Url starts here

  static String getFamilyMemberOtpUrl(userName, phone) {
    return "api/v6/members/{username}/get-add-family-member-otp?username=$userName&phone=$phone";
  }

  static String getFamilyMembersUrl(userId, page, size) {
    return "api/v6/members/my-family-members?userId=$userId&page=$page&size=$size";
  }

  static String getUserByUsernameUrl(userName) {
    return "api/v6/users/$userName";
  }

  //TODO send familyMember in @Body param
  static String addFamilyMemberUrl(familyMember) {
    return "api/v6/members";
  }

  //TODO send familyMember in @Body param
  static String updateFamilyMemberUrl(id, familyMember) {
    return "api/v6/members/$id";
  }

  /// FamilyMember Url ends here


  /// Feedback Url starts here

  //TODO send feedback in @Body param
  static String sendFeedbackUrl(feedback) {
    return "/api/v6/feedbacks";
  }

  /// Feedback Url ends here

  /// MasterData Url starts here

  static String getMasterDataUrl(feedback) {
    return "api/v6/label-registries";
  }

  /// MasterData Url ends here

  /// Address Url starts here

  static String getUnionsUrl(page, size) {
    return "/api/v6/unions?page=$page&size=$size";
  }

  static String getDivisionUrl(page, size) {
    return "/api/v6/divisions?page=$page&size=$size";
  }

  static String getDistrictUrl(page, size) {
    return "/api/v6/districts?page=$page&size=$size";
  }

  static String getThanaUrl(page, size) {
    return "/api/v6/upazilas?page=$page&size=$size";
  }

  static String getAddressUrl(id, page, size) {
    return "/api/v6/addresses/$id?page=$page&size=$size";
  }

  //TODO send address in @Body param
  static String sendAddressUrl(address) {
    return "/api/v6/addresses";
  }

  //TODO send address in @Body param
  static String updateAddressUrl(id, address) {
    return "/api/v6/addresses/$id";
  }

  /// Address Url ends here

  /// WaitingList Url starts here

  static String getWaitingListUrl(userId, fromDate, toDate, status, referTo, page, size) {
    return "/api/v1/corporate/dhc/doctor/dashboard/patient/waiting?user_id=$userId&from_date=$fromDate&to_date=$toDate&status=$status&refer_to=$referTo&page=$page&size=$size";
  }

  /// WaitingList Url ends here

  /// Referral Url starts here

  static String getReferralsUrl(userId, createdBy, prescriptionId, page, size) {
    return "/api/v1/referrals?user_id=$userId&created_by=$createdBy&prescription_id=$prescriptionId&page=$page&size=$size";
  }

  //TODO send address in @Body param
  static String sendReferralUrl(referral) {
    return "/api/v1/referrals";
  }

  /// Referral Url ends here

  /// Facility Url starts here

  static String getFacilitiesUrl(query, page, size) {
    return "api/v6/facility?q=$query&page=$page&size=$size";
  }

  /// Facility Url ends here

  static String getFaqListUrl(userId) {
    return "faq_list";
  }
}
