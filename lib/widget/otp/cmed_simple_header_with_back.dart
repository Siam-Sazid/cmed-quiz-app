import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/color_util.dart';

class CMEDSimpleHeaderWithBack extends BaseStatelessWidget {
  final String? title;
  Function? onClickAction;

  CMEDSimpleHeaderWithBack(this.title, {this.onClickAction});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      elevation: 2,
      shadowColor: CMEDColor.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0.0),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              IconButton(
                icon: const Icon(
                  Icons.arrow_back,
                  color: CMEDColor.primaryColor,
                ),
                onPressed: () {
                  Get.back();
                },
              ),
              Text(
                title!,
                style: const TextStyle(
                  fontSize: 16.0,
                  color: CMEDColor.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // ),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }
}
