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

  static String getFamilyMemberUrl() {
    return "family_member";
  }

  static String getDoctorInfoUpUrl() {
    return "doctor_info";
  }

  static String getCmedAddListUrl() {
    return "cmed_add_list";
  }

  static String getLabReportListUrl() {
    return "lab_report";
  }

  static String getPrescriptionListUrl() {
    return "prescription";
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

  static String getNotificationListUrl(userId, accessToken, page, size) {
    return "api/v1/push-notification/user/$userId?access_token=$accessToken&page=$page&size=$size";
  }

  static String getNotificationUrl(id, accessToken) {
    return "api/v1/push-notification/$id?access_token=$accessToken";
  }

  static String getFaqListUrl(userId) {
    return "faq_list";
  }
}
