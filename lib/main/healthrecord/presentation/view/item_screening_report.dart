import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/text_utils.dart';

class ItemScreeningReport extends StatelessWidget {
  MeasurementDTO item;
  Function? onClickAction;

  ItemScreeningReport(this.item, {Key? key, this.onClickAction}) : super(key: key);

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
                  padding: const EdgeInsets.only(left: 12, top: 12, right: 4, bottom: 12),
                  child: Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(40), border: Border.all(color: Colors.green, width: 2.0, style: BorderStyle.solid)),
                      child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: SvgPicture.asset(width: 38, "assets/images/screening/ic_temp.svg"))),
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
                          child: Text('${item.measurementTypeCodeId}',
                              style: CMEDTextUtils.itemTitleTextStyle),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text(
                            item.result?.status ?? '',
                            style: const TextStyle(
                                color: Colors.green,
                                fontSize: 14,
                                fontWeight: FontWeight.w700),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text('Date: ${item.measuredAt}',
                              style: CMEDTextUtils.itemSubtitleTextStyle),
                        ),
                      ],
                    ),
                  )),
              Padding(
                  padding: const EdgeInsets.all(12), child:
              Row(
                children: [
                  Text("${item.result?.value}"),
                  Text("${item.measurementTypeCodeId}")
                ],
              ),)
            ],
          ),
        ),
      ),
    );
  }
}
