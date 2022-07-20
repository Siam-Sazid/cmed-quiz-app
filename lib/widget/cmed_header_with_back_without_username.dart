import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';

class CMEDHeaderWithBackWithOutUserName extends StatelessWidget {
  final String? title;
  Function? onClickAction;

  CMEDHeaderWithBackWithOutUserName(this.title, {this.onClickAction});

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
          // InkWell(
          //   splashColor: CMEDColor.accentBackgroundColor,
          //   onTap: () {
          //     if (onClickAction != null) {
          //       onClickAction!();
          //     }
          //   },
          //   child:
          // ),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }
}
