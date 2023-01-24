import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_and%20_lab_report_base_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/text_utils.dart';

class ItemPrescription extends StatelessWidget {
  PrescriptionAndLabReportBaseDto item;
  Function? onClickAction;

  ItemPrescription(this.item, {Key? key, this.onClickAction}) : super(key: key);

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
                      "assets/images/healthrecord/ic_prescription_rx.svg")),
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text("${'label_referral_id'.tr} - ${item.getReferralId(item)}",
                          style: CMEDTextUtils.itemTitleTextStyle),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                        "${'label_prescription_id'.tr} - ${item.getPrescriptionId(item)}",
                        style: CMEDTextUtils.itemSubtitleTextStyle,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                        item.getDoctorName(item),
                        style: CMEDTextUtils.itemSubtitleTextStyle,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                          item.getPrescribedDate(item),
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
          width: 48, "assets/images/healthrecord/ic_prescription_rx.svg"),
    );
  }
}
