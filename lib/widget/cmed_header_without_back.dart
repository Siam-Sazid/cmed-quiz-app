import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';
import '../utils/text_utils.dart';

class CMEDHeaderWithoutBack extends StatelessWidget {
  final UserDTO? loggedUserDTO;
  Function? onClickAction;
  Function? onNavigationClick;

  CMEDHeaderWithoutBack(this.loggedUserDTO, {this.onClickAction,this.onNavigationClick});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      elevation: 2,
      shadowColor: CMEDColor.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0.0),
      ),
      child: Row(
        children: [
          Padding(
              padding: const EdgeInsets.all(12),
              child: CircleAvatar(
                radius: 32,
                backgroundColor: Colors.grey.shade100,
                backgroundImage:
                const AssetImage('assets/images/profile_demo.png'),
              ),),
          Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(loggedUserDTO?.fullName ??'',
                          style: CMEDTextUtils.itemTitleTextStyle),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.0,horizontal: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () => {
                              if (onClickAction != null) {onClickAction!()},
                            },
                            child: Text(
                              loggedUserDTO?.contactNumber?? '',
                              style: CMEDTextUtils.itemSubtitleTextStyle,
                            ),
                          ),
                          InkWell(
                              onTap: () => {
                                if (onClickAction != null) {onClickAction!()},
                              },
                              child: const SizedBox(width: 4,)),
                          Stack(
                            children: [
                              InkWell(
                                onTap: () => {
                                  if (onNavigationClick != null) {onNavigationClick!()},
                                },
                                child: const Icon(
                                  Icons.arrow_drop_down_outlined,
                                  color: CMEDColor.primaryColor,
                                ),
                              ),
                            ],
                          )

                        ],
                      ),
                    ),

                  ],
                ),
              )),
          InkWell(
            onTap: () => {
              if (onClickAction != null) {onClickAction!()},
            },
            child: const Padding(
                padding: EdgeInsets.all(8), child: Icon(Icons.menu_open,color: CMEDColor.primaryColor,)),
          )
        ],
      ),
    );
  }
}
