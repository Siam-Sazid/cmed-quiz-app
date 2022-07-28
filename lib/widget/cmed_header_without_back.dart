import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import '../utils/color_util.dart';
import '../utils/text_utils.dart';
import 'bottomsheet/bottom_sheet_navigator.dart';

class CMEDHeaderWithoutBack extends StatelessWidget {
  final UserDTO? loggedUserDTO;
  Function? onClickAction;
  Function? onNavigationClick;
  int? notificationCount;
  String? notificationCountText;

  CMEDHeaderWithoutBack(this.loggedUserDTO,
      {this.onClickAction, this.onNavigationClick, this.notificationCount}) {
    if (notificationCount == null || notificationCount! <= 0) {
      notificationCountText = '';
    } else {
      if (notificationCount! > 9) {
        notificationCountText = '9+';
      } else {
        notificationCountText = notificationCount!.toString();
      }
    }
  }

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
            padding: const EdgeInsets.all(8),
            child: CircleAvatar(
              radius: 32,
              backgroundColor: Colors.grey.shade100,
              backgroundImage:
                  const AssetImage('assets/images/profile_demo.png'),
            ),
          ),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
                  child: Text(loggedUserDTO?.fullName ?? '',
                      style: CMEDTextUtils.itemTitleTextStyle),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 2.0, horizontal: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () => {
                          showFamilyMemberList(),
                          if (onClickAction != null) {onClickAction!()},
                        },
                        child: Text(
                          loggedUserDTO?.contactNumber ?? '',
                          style: CMEDTextUtils.itemSubtitleTextStyle,
                        ),
                      ),
                      InkWell(
                          onTap: () => {
                            showFamilyMemberList(),
                                if (onClickAction != null) {onClickAction!()},
                              },
                          child: const SizedBox(
                            width: 4,
                          )),
                      Stack(
                        children: [
                          InkWell(
                            onTap: () => {
                              showFamilyMemberList(),
                              if (onClickAction != null)
                                {onClickAction!()},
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
          Stack(
            children: [
              InkWell(
                onTap: () => {
                  if (onNavigationClick != null) {onNavigationClick!()},
                },
                child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.menu,
                      color: CMEDColor.primaryColor,
                    )),
              ),
              Visibility(
                visible: notificationCount != null && notificationCount! > 0,
                child: Positioned(
                    top: 5.0,
                    right: 5.0,
                    child: InkWell(
                      onTap: () => {
                        if (onNavigationClick != null) {onNavigationClick!()},
                      },
                      child: CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.red,
                          child: Center(
                              child: Text(
                            notificationCountText!,
                            style: const TextStyle(
                                color: CMEDColor.whiteColor, fontSize: 8),
                          ))),
                    )),
              ),
            ],
          )
        ],
      ),
    );
  }

  void showFamilyMemberList(){
    CMEDBottomSheetNavigator.openFamilyMemberListBottomSheet(items: [
      FamilyMember(name: 'Samira Hoque',contactNumber: '01911987777',age: 'Age: 43',relation: 'Self'),
      FamilyMember(name: 'Khaleda Akter',contactNumber: '0191198786',age: 'Age: 23',relation: 'Sister'),
      FamilyMember(name: 'Kulsum Akter',contactNumber: '0191198332',age: 'Age: 2',relation: 'Sister'),
    ]);
  }
}
