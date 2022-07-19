import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';

class CMEDFromToDatePicker extends StatefulWidget {
  String? fromTitle;
  String? toTitle;
  String? selectDateTitle;
  Function? onClickFromDate;
  Function? onClickToDate;

  CMEDFromToDatePicker({Key? key, this.fromTitle, this.toTitle,this.selectDateTitle,this.onClickFromDate,this.onClickToDate})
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
              const SizedBox(width: 2,),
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
                      onTap: (){
                        if(widget.onClickFromDate!=null) {
                          widget.onClickFromDate!();
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(widget.selectDateTitle ?? 'label_select_date'.tr,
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
                      onTap: (){
                        if(widget.onClickToDate!=null) {
                          widget.onClickToDate!();
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(widget.selectDateTitle ?? 'label_select_date'.tr,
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
}
