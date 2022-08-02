class AllUrl {

  static String getLoginUrl() {
    return "facts";
  }

  static String getSignUpUrl(){
    return "sign_up";
  }

  static String getFamilyMemberUrl(){
    return "family_member";
  }

  static String getDoctorInfoUpUrl(){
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
  static String getNotificationListUrl(userId) {
    return "notification_list";
  }
  static String getFaqListUrl(userId) {
    return "faq_list";
  }
}
