import 'package:age_calculator/age_calculator.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_date_picker_fork/flutter_cupertino_date_picker_fork.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CustomDateUtils {
  static const String DD_MMM_YYYY = 'dd MMM yyyy';
  static const String DD_MM_YYYY = 'dd MM yyyy';
  static const String DD_MMM_YYYY_HH_MM_A = 'dd MMM yyyy, hh:mm a';
  static const String DD_MMM_YYYY_n_HH_MM_A = 'dd MMM yyyy,\n hh:mm a';
  static const String HH_MM_A = '(hh:mm a)';
  static const String MMM_YYYY = 'MMM yyyy';

  static String format(int? timeInMilliseconds, {String format = DD_MMM_YYYY}) {
    if (timeInMilliseconds == null) return 'N/A';
    return DateFormat(format).format(
        DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds));
  }

  static String getYearMonthDayFromLong(int? timeInMilliseconds) {
    if (timeInMilliseconds == null) return 'N/A';
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds);

    var age = "";
    "${AgeCalculator
        .age(dateTime)
        .years}${'label_y'.tr} ${AgeCalculator
        .age(dateTime)
        .months}${'label_m'.tr} ${AgeCalculator
        .age(dateTime)
        .days}${'label_d'.tr}";

    if (AgeCalculator
        .age(dateTime)
        .years > 0) {
      age += "${AgeCalculator
          .age(dateTime)
          .years}${'label_y'.tr}";
    }
    if (AgeCalculator
        .age(dateTime)
        .months > 0) {
      age += " ${AgeCalculator
          .age(dateTime)
          .months}${'label_m'.tr}";
    }
    if (AgeCalculator
        .age(dateTime)
        .days > 0 || age.isEmpty) {
      age += " ${AgeCalculator
          .age(dateTime)
          .days}${'label_d'.tr}";
    }

    return age.trim();
  }

  static String getYearFromLong(int? timeInMilliseconds) {
    if (timeInMilliseconds == null) return 'N/A';
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds);
    return "${AgeCalculator
        .age(dateTime)
        .years}";
  }

  static openDatePicker(BuildContext context, Function onConfirm,
      {DateTime ? maxDateTime, DateTime ? minDateTime, DateTime ? initialDateTime, Function? onDateChange,}) {
    return DatePicker.showDatePicker(context,
        pickerTheme: const DateTimePickerTheme(showTitle: true),
        onMonthChangeStartWithFirstDate: true,
        onClose: () =>
        {
          debugPrint("onClose"),
        },
        onCancel: () =>
        {
          debugPrint("onCancel"),
        },
        onConfirm: (DateTime dateTime, List<int> selectedIndex) =>
        {
          onConfirm(dateTime),
          debugPrint("onConfirm$dateTime selectedIndex:$selectedIndex"),
        },
        onChange: (DateTime dateTime, List<int> selectedIndex) =>
        {
          debugPrint("onChange$dateTime selectedIndex:$selectedIndex"),
        },
        minDateTime: minDateTime ?? DateTime(1910),
        maxDateTime: maxDateTime ?? DateTime.now(),
        initialDateTime: initialDateTime ?? DateTime.now(),
        pickerMode: DateTimePickerMode.date);
  }

  static String getFormattedDate(DateTime dateTime) {
    return formatDate(dateTime, [dd, ' ', M, ' ', yyyy]);
  }

  static DateTime getLastTime(DateTime date) {
    return DateTime(
        date.year,
        date.month,
        date.day,
        23,
        59,
        59,
        999);
  }

  static DateTime getFirstTime(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  static DateTime getThisMonthsFirstDate() {
    return DateTime.now().subtract(Duration(days: DateTime
        .now()
        .day - 1));
  }

  static DateTime getDateTimeSubtractedFromTimeByUnit(
      {String? unit, int time = 0}) {
    var now = DateTime.now();
    DateTime date = DateTime(now.year, now.month, now.day - time);
    if (unit == "WEEK") {
      date = DateTime(now.year, now.month, now.day - time * 7);
    } else if (unit == "MONTH") {
      date = DateTime(now.year, now.month - time, now.day);
    } else if (unit == "YEAR") {
      date = DateTime(now.year - time, now.month - time, now.day);
    }
    return date;
  }

  static String getFormattedDateSubtractedFromTimeByUnit(
      {String? unit, int time = 0}) {
    DateTime date = getDateTimeSubtractedFromTimeByUnit(unit: unit, time: time);
    return CustomDateUtils.format(date.millisecondsSinceEpoch);
  }

  static String getYearOrMonthOrDayFromDateTime(DateTime? dateTime) {
    if (dateTime == null) return 'N/A';
    int years = AgeCalculator
        .age(dateTime)
        .years;
    int months = AgeCalculator
        .age(dateTime)
        .months;
    int days = AgeCalculator
        .age(dateTime)
        .days;
    if (years == 0) {
      if (months == 0) {
        if(days > 6 && days < 31) {
          return "${(days/7).floor()} weeks";
        }
        return "$days days";
      }
      return "$months months";
    }
    return "$years years";
  }

  static String getYearOrMonthOrDayFromLong(int? timeInMilliseconds) {
    if (timeInMilliseconds == null) return 'N/A';
    DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(timeInMilliseconds);
    return getYearOrMonthOrDayFromDateTime(dateTime);
  }
}

