import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ItemMyHealthMeasurement extends StatelessWidget {
  MeasurementDTO item;
  Function? onClickAction;

  ItemMyHealthMeasurement(this.item, {Key? key, this.onClickAction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 4),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: () => {
            if (onClickAction != null) {onClickAction!()},
          },
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: SvgPicture.asset(width: 38, height: 38, item.getAssetPath()),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      item.measurementTypeName ?? '',
                      style: const TextStyle(
                        fontSize: 18.0,
                        color: CMEDColor.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                ],
              ),
              Center(
                child: SvgPicture.asset("assets/images/healthrecord/img_my_health_measurement_graph.svg"),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      child: Text(item.result?.status ?? '',
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Color(item.getColorCode()),
                            fontWeight: FontWeight.w500,
                          )),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "${item.getShortName()} ${item.getMeasurementValueWithUnitString()}",
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Color(item.getColorCode()),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(
                              CustomDateUtils.format(item.measuredAt,
                                  format: CustomDateUtils.DD_MMM_YYYY_HH_MM_A),
                              style: CMEDTextUtils.labelTextStyle,
                            ))
                      ],
                    ),
                  )
                ],
              )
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
