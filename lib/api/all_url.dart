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

  static String updateNotification(id, notification) {
    return "/api/v1/push-notification/$id";
  }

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


  static String getFaqListUrl(userId) {
    return "faq_list";
  }
}
