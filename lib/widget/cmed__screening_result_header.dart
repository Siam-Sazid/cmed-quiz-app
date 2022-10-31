import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';

class CMEDScreeningResultHeader extends BaseStatelessWidget {
  final String? title;
  Function? onClickAction;

  CMEDScreeningResultHeader(this.title, {this.onClickAction});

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
              const SizedBox(
                width: 24.0,
                height: 48,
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

            Row(
              children: <Widget>[
                const SizedBox(
                  width: 24.0,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        getSelectedDTO()?.getFullName() ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: CMEDColor.blackColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        getSelectedDTO()?.phone ?? '',
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: CMEDColor.blackColor,
                          fontWeight: FontWeight.normal,
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                const Visibility(
                    visible: false,
                    child: Icon(
                      Icons.arrow_drop_down_outlined,
                      color: CMEDColor.primaryColor,
                    ))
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
