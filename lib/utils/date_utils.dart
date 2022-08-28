import 'package:age_calculator/age_calculator.dart';
import 'package:intl/intl.dart';

class CustomDateUtils {
  static const String DD_MMM_YYYY = 'dd MMM yyyy';
  static const String DD_MMM_YYYY_HH_MM_A = 'dd MMM yyyy, hh:mm a';
  static const String YYYYMMDD_HHMMSS = 'yyyyMMdd_HHmmss';

  static String format(int? timeInMilliseconds, {String format = DD_MMM_YYYY}) {
    if(timeInMilliseconds == null) return 'N/A';
   return DateFormat(format).format(DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds));
  }

  static String getYearMonthDayFromLong(int? timeInMilliseconds) {
    if(timeInMilliseconds == null) return 'N/A';
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds);
    return "${AgeCalculator.age(dateTime).years}Y ${AgeCalculator.age(dateTime).months}M ${AgeCalculator.age(dateTime).days}D";
  }

  static String getYearFromLong(int? timeInMilliseconds) {
    if(timeInMilliseconds == null) return 'N/A';
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds);
    return "${AgeCalculator.age(dateTime).years}";
  }
}