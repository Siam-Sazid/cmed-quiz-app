import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/text_utils.dart';

class ItemScreeningReport extends StatelessWidget {
  MeasurementDTO item;
  Function? onClickAction;

  ItemScreeningReport(this.item, {Key? key, this.onClickAction})
      : super(key: key);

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
                padding: const EdgeInsets.only(
                    left: 12, top: 12, right: 4, bottom: 12),
                child: Container(
                    height: 64,
                    width: 64,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                            color: Color(item.getColorCode()),
                            width: 3.0,
                            style: BorderStyle.solid)),
                    child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: SvgPicture.asset(width: 38, height: 38, item.getAssetPath()))),
              ),
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(item.getMeasurementNameString(),
                          style: CMEDTextUtils.itemTitleTextStyle),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                        item.getStatus() ?? '',
                        style: TextStyle(
                            color: Color(item.getColorCode()),
                            fontSize: 14,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text('${'label_date'.tr}: ${CustomDateUtils.format(item.measuredAt)}',
                          style: CMEDTextUtils.itemSubtitleTextStyle),
                    ),
                  ],
                ),
              )),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Text(item.getMeasurementValueWithUnitString()),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
