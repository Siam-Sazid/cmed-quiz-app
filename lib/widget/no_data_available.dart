import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';
import '../utils/text_utils.dart';

class NoDataView extends BaseStatelessWidget {
  String? message;

  NoDataView({Key? key, this.message}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        height: 120,
        child: Center(
          child: Card(
            shadowColor: CMEDColor.primaryColor,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(message ?? 'message_no_data'.tr,style: CMEDTextUtils.labelTextStyle,),
            ),
          ),
        ),
      ),
    );
  }
}
