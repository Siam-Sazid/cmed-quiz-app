import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';

class CMEDHeaderWithBack extends StatelessWidget {
  final String? title;
  final LoggedUserDTO? loggedUserDTO;
  Function? onClickAction;

  CMEDHeaderWithBack(this.title, this.loggedUserDTO, {this.onClickAction});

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
            Row(
              children: <Widget>[
                const SizedBox(
                  width: 48.0,
                ),
                Text(
                  loggedUserDTO?.getFullName() ?? 'Eram Noor',
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: CMEDColor.blackColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  width: 4,
                ),
                Text(
                  loggedUserDTO?.phone ?? '01911-445566',
                  style: const TextStyle(
                    fontSize: 14.0,
                    color: CMEDColor.blackColor,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(
                  width: 4,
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
