import 'package:intl/intl.dart';

class CustomDateUtils {
  static const String DD_MMM_YYYY = 'dd MMM yyyy';
  static const String DD_MMM_YYYY_HH_MM_A = 'dd MMM yyyy, hh:mm a';
  static const String YYYYMMDD_HHMMSS = 'yyyyMMdd_HHmmss';

  static String format(int? timeInMilliseconds, {String format = DD_MMM_YYYY}) {
    if(timeInMilliseconds == null) return 'N/A';
    String formattedDate;
    formattedDate = DateFormat(format).format(
        DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds));

    return formattedDate;
  }
}