class AllUrl {

  static String getLoginUrl() {
    return "facts";
  }

  static String getSignUpUrl(){
    return "sign_up";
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

  static String getSearchResultListUrl() {
    return "search";
  }
}
