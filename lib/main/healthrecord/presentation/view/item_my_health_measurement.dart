import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/text_utils.dart';

class ItemMyHealthMeasurement extends StatelessWidget {
  MeasurementDTO item;
  Function? onClickAction;

  ItemMyHealthMeasurement(this.item, {Key? key, this.onClickAction})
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
                          child: Text('Report Date: ${item.date}',
                              style: CMEDTextUtils.itemTitleTextStyle),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text(
                            item.name ?? '',
                            style: CMEDTextUtils.itemSubtitleTextStyle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text(
                            item.name ?? '',
                            style: CMEDTextUtils.itemSubtitleTextStyle,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text('Uploaded: ${item.date}',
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
