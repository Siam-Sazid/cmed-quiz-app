import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CMEDMeasurementRunningMessage extends BaseStatefulWidget {
  String text;

  CMEDMeasurementRunningMessage(this.text, {super.key});

  @override
  State<CMEDMeasurementRunningMessage> createState() =>
      _CMEDMeasurementRunningMessage();
}

class _CMEDMeasurementRunningMessage
    extends State<CMEDMeasurementRunningMessage> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SvgPicture.asset(
              "assets/images/common/ic_pending.svg",
              width: 48,
            )

            // RotationTransition(
            //   turns: CurvedAnimation(
            //       parent: AnimationController(
            //           duration: const Duration(seconds: 5), vsync: this)
            //         ..repeat(reverse: false),
            //       curve: Curves.easeInOut),
            //   child: SvgPicture.asset(
            //     "assets/images/common/ic_pending.svg",
            //     width: 48,
            //   ),
            // ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              child: Center(
                child: Text(widget.text,
                    style: CMEDTextUtils.header1TextStyle.copyWith()),
              ),
            ),
          )
        ],
      ),
    );
  }
}
