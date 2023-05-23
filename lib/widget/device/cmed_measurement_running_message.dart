import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';


class CMEDMeasurementRunningMessage extends BaseStatelessWidget {
  Function? onClickAction;

  CMEDMeasurementRunningMessage({this.onClickAction});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Row(
          children: [
            SvgPicture.asset(
                "assets/images/common/ic_pending.svg",
                semanticsLabel: "label",
                width:40 ,
            ),
             Expanded(
              child: Padding(
                padding: const EdgeInsets
                    .symmetric(
                    vertical: 20,
                    horizontal: 10),
                child: Center(
                  child: Text(
                    'Your device is connected and ready to work ',
                    style: CMEDTextUtils.header1TextStyle.copyWith()
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
