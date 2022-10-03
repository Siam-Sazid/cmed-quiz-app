import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cupertino_date_picker_fork/flutter_cupertino_date_picker_fork.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';

class CMEDFromToDatePicker extends StatefulWidget {
  String? fromTitle;
  String? toTitle;
  DateTime? selectFromDate;
  DateTime? minFromDate;
  DateTime? selectToDate;
  Function? onSelectFromDate;
  Function? onSelectToDate;
  var selectedDate = DateTime.now().obs;

  CMEDFromToDatePicker(
      {Key? key,
      this.fromTitle,
      this.toTitle,
      this.selectFromDate,
      this.minFromDate,
      this.selectToDate,
      this.onSelectFromDate,
      this.onSelectToDate})
      : super(key: key);

  @override
  State<CMEDFromToDatePicker> createState() => _CMEDFromToDatePickerState();
}

class _CMEDFromToDatePickerState extends State<CMEDFromToDatePicker> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                width: 2,
              ),
              Expanded(
                  flex: 1,
                  child: Text(widget.fromTitle ?? 'label_view_data_from'.tr,
                      style: const TextStyle(
                          color: CMEDColor.blackColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold))),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                  flex: 1,
                  child: Text(widget.toTitle ?? 'label_to'.tr,
                      style: const TextStyle(
                          color: CMEDColor.blackColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold))),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                  flex: 1,
                  child: Card(
                    color: CMEDColor.datePickerBgColor,
                    margin: const EdgeInsets.symmetric(horizontal: 0),
                    shadowColor: CMEDColor.cardShadowColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                    elevation: 2,
                    child: InkWell(
                      splashColor: CMEDColor.accentBackgroundColor,
                      onTap: () {
                        datePicker(true, maxDate: widget.selectToDate ?? DateTime.now(), minDate: widget.minFromDate, initialDateTime: widget.selectFromDate);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                _getFormattedDate(widget.selectFromDate) ??
                                    'label_select_date'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.datePickerTextColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal)),
                            const Icon(
                              Icons.calendar_today_outlined,
                              color: CMEDColor.primaryColor,
                              size: 18,
                            )
                          ],
                        ),
                      ),
                    ),
                  )),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                  flex: 1,
                  child: Card(
                    color: CMEDColor.datePickerBgColor,
                    margin: const EdgeInsets.symmetric(horizontal: 0),
                    shadowColor: CMEDColor.cardShadowColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                    elevation: 2,
                    child: InkWell(
                      splashColor: CMEDColor.accentBackgroundColor,
                      onTap: () {
                        datePicker(false, maxDate: DateTime.now(), minDate: widget.selectFromDate, initialDateTime: widget.selectToDate);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                _getFormattedDate(widget.selectToDate) ??
                                    'label_select_date'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.datePickerTextColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.normal)),
                            const Icon(
                              Icons.calendar_today_outlined,
                              color: CMEDColor.primaryColor,
                              size: 18,
                            )
                          ],
                        ),
                      ),
                    ),
                  )),
            ],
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

  datePicker(bool isFrom, {maxDate, minDate, initialDateTime}) {
    return DatePicker.showDatePicker(context,
        pickerTheme: DateTimePickerTheme.Default,
        maxDateTime: maxDate,
        minDateTime: minDate,
        initialDateTime: initialDateTime,
        onMonthChangeStartWithFirstDate: true,
        onClose: () => {
              debugPrint("onClose"),
            },
        onCancel: () => {
              debugPrint("onCancel"),
            },
        onConfirm: (DateTime dateTime, List<int> selectedIndex) => {
              setState(() {
                if (isFrom) {
                  widget.selectFromDate = dateTime;
                  if (widget.onSelectFromDate != null) {
                    widget.onSelectFromDate!(dateTime);
                  }
                } else {
                  widget.selectToDate = dateTime;
                  if (widget.onSelectToDate != null) {
                    widget.onSelectToDate!(dateTime);
                  }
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

  String? _getFormattedDate(DateTime? dateTime) {
    if (dateTime == null) return null;
    return formatDate(dateTime, [dd, ' ', M, ' ', yyyy]);
  }
}
