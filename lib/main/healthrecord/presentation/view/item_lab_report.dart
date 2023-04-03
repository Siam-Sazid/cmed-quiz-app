import 'package:cmed_user_app_flutter/widget/marquee_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../domain/dto/lab_report_dto.dart';

class ItemLabReport extends StatelessWidget {
  LabReportDTO item;
  Function? onClickAction;

  ItemLabReport(this.item, {Key? key, this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: () => {
            if (onClickAction != null) {onClickAction!()},
          },
          child: Row(
            children: [
              Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                      width: 48,
                      "assets/images/healthrecord/ic_lab_report.svg")),
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: MarqueeWidget(
                        direction: Axis.horizontal,
                        child: Text("${(item.reportName == null || item.reportName?.isEmpty == true) ? "N/A" : item.reportName}",
                            style: CMEDTextUtils.itemTitleTextStyle, maxLines: 1,),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text("${(item.labName == null || item.labName?.isEmpty == true) ? "N/A" : item.labName}",
                          style: CMEDTextUtils.itemSubtitleTextStyle),
                    ),
                    Visibility(
                      visible: (item.facilityName != null && item.facilityName?.isNotEmpty == true),
                        child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                        item.facilityName ?? '',
                        style: CMEDTextUtils.itemSubtitleTextStyle,
                      ),
                    )),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                        '${'label_completion_date'.tr}: ${CustomDateUtils.format(item.reportDate, format: CustomDateUtils.DD_MMM_YYYY)}',
                        style: CMEDTextUtils.itemSubtitleTextStyle,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text("${'label_uploaded'.tr}: ${CustomDateUtils.format(item.createdAt, format: CustomDateUtils.DD_MMM_YYYY_HH_MM_A)}",
                          style: CMEDTextUtils.itemSubtitleTextStyle),
                    ),
                  ],
                ),
              )),
              const Padding(
                  padding: EdgeInsets.all(8), child: Icon(Icons.navigate_next))
            ],
          ),
        ),
      ),
    );
  }

  Widget _getLeadingWidget() {
    return SizedBox(
      height: double.infinity,
      child: SvgPicture.asset(
          width: 48, "assets/images/healthrecord/ic_lab_report.svg"),
    );
  }
}
