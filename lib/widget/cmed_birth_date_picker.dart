import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_date_picker_fork/flutter_cupertino_date_picker_fork.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';

class CMEDBirthDatePicker extends StatefulWidget {
  String? fromTitle;
  String? toTitle;
  String? selectFromDateTitle;
  String? selectToDateTitle;
  Function? onClickFromDate;
  Function? onClickToDate;
  var selectedDate = DateTime.now().obs;

  CMEDBirthDatePicker(
      {Key? key,
      this.fromTitle,
      this.toTitle,
      this.selectFromDateTitle,
      this.selectToDateTitle,
      this.onClickFromDate,
      this.onClickToDate})
      : super(key: key);

  @override
  State<CMEDBirthDatePicker> createState() => _CMEDBirthDatePickerState();
}

class _CMEDBirthDatePickerState extends State<CMEDBirthDatePicker> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.accentBackgroundColor,
      height: 48,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            splashColor: CMEDColor.accentBackgroundColor,
            onTap: () {
              if (widget.onClickFromDate != null) {
                widget.onClickFromDate!();
              }

              datePicker(true);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
                    child: Text(
                        widget.selectFromDateTitle ??
                            'label_date_of_birth'.tr,
                        style: const TextStyle(
                            color: CMEDColor.datePickerTextColor,
                            fontSize: 12,
                            fontWeight: FontWeight.normal)),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 2),
                    child: Icon(
                      Icons.calendar_today_outlined,
                      color: CMEDColor.primaryColor,
                      size: 18,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool disableDate(DateTime day) {
    if ((day.isAfter(DateTime.now().subtract(const Duration(days: 1))) &&
        day.isBefore(DateTime.now().add(const Duration(days: 5))))) {
      return true;
    }
    return false;
  }

  datePicker(bool isFrom) {
    return DatePicker.showDatePicker(context,
        pickerTheme: DateTimePickerTheme.Default,
        onMonthChangeStartWithFirstDate: true,
        onClose: () => {
              debugPrint("onClose"),
            },
        onCancel: () => {
              debugPrint("onCancel"),
            },
        onConfirm: (DateTime dateTime, List<int> selectedIndex) => {
              setState(() {
                if(isFrom) {
                  widget.selectFromDateTitle = _getFormattedDate(dateTime);
                } else {
                  widget.selectToDateTitle = _getFormattedDate(dateTime);
                }
              }),
              debugPrint("onConfirm$dateTime selectedIndex:$selectedIndex"),
              widget.selectedDate.value = dateTime,
            },
        onChange: (DateTime dateTime, List<int> selectedIndex) => {
              debugPrint("onChange$dateTime selectedIndex:$selectedIndex"),
            },
        pickerMode: DateTimePickerMode.date);
  }
  String _getFormattedDate(DateTime dateTime){
    return formatDate(dateTime, [dd, ' ', M, ' ', yyyy]);

  }
}
