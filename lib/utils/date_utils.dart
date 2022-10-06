import 'package:age_calculator/age_calculator.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_date_picker_fork/flutter_cupertino_date_picker_fork.dart';
import 'package:intl/intl.dart';

class CustomDateUtils {
  static const String DD_MMM_YYYY = 'dd MMM yyyy';
  static const String DD_MM_YYYY = 'dd MM yyyy';
  static const String DD_MMM_YYYY_HH_MM_A = 'dd MMM yyyy, hh:mm a';
  static const String YYYY_MM_DD_HH_MM = 'yyyy_MM_dd_hh_mm';
  static const String DD_HH_MM_A = 'dd(hh:mm a)';
  static const String MMM_YYYY = 'MMM yyyy';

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

 static openDatePicker(BuildContext context,Function onConfirm,{DateTime ? maxDateTime,DateTime ? minDateTime,DateTime ? initialDateTime,Function? onDateChange,}) {
    return DatePicker.showDatePicker(context,
        pickerTheme: const DateTimePickerTheme(showTitle: true),
        onMonthChangeStartWithFirstDate: true,
        onClose: () => {
          debugPrint("onClose"),
        },
        onCancel: () => {
          debugPrint("onCancel"),
        },
        onConfirm: (DateTime dateTime, List<int> selectedIndex) => {
          onConfirm(dateTime),
          debugPrint("onConfirm$dateTime selectedIndex:$selectedIndex"),
        },
        onChange: (DateTime dateTime, List<int> selectedIndex) => {
          debugPrint("onChange$dateTime selectedIndex:$selectedIndex"),
        },
        minDateTime: minDateTime ?? DateTime(1910),
        maxDateTime: maxDateTime ??  DateTime.now(),
        initialDateTime: initialDateTime ?? DateTime.now(),
        pickerMode: DateTimePickerMode.date);
  }
    static String getFormattedDate(DateTime dateTime){
    return formatDate(dateTime, [dd, ' ', M, ' ', yyyy]);

  }

  static DateTime getLastTime(date) {
    return date.add(const Duration(days: 1)).subtract(const Duration(milliseconds: 1));
  }

  static DateTime getFirstTime(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime getThisMonthsFirstDate() {
    return DateTime.now().subtract(Duration(days: DateTime.now().day - 1));
  }
}