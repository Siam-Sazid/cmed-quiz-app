import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemHealthStatusLeft extends StatelessWidget {
  MeasurementDTO item;

  ItemHealthStatusLeft(this.item, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '23.6',
            style: TextStyle(
              fontSize: 18.0,
              color: CMEDColor.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12.0),
          Row(
            children: [
              Container(
                decoration: const BoxDecoration(
                    borderRadius:
                        BorderRadius.horizontal(left: Radius.circular(4)),
                    color: CMEDColor.whiteColor),
                alignment: Alignment.center,
                padding: const EdgeInsets.all(4),
                width: 46,
                height: 46,
                child: const Text(
                  'BMI',
                  style: TextStyle(
                    fontSize: 18.0,
                    color: CMEDColor.primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                  decoration: const BoxDecoration(
                      borderRadius:
                          BorderRadius.horizontal(right: Radius.circular(4)),
                      color: CMEDColor.colorGreen),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(12),
                  width: 46,
                  height: 46,
                  child: SvgPicture.asset("assets/images/healthrecord/ic_check.svg"))
            ],
          ),
        ],
      ),
    );
  }
}
