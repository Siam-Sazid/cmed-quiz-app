abstract class PrescriptionAndLabReportBaseDto {
  int getItemType();

  static const VIEW_TYPE_LAB_REPORT = 0;
  static const VIEW_TYPE_PRESCRIPTION = 1;
}
