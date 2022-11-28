import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../main/auth/login/domain/dto/user_dto.dart';
import '../main/image/full_image_view.dart';
import '../utils/color_util.dart';
import '../utils/text_utils.dart';

class CMEDHeaderWithoutBack extends BaseStatelessWidget {
  Function? onClickAction;
  Function? onNavigationClick;
  int? notificationCount;
  String? notificationCountText;
  LoggedUserDTO selectedUserDTO;

  CMEDHeaderWithoutBack(
      this.selectedUserDTO,
      {this.onClickAction,
      this.onNavigationClick,
      this.notificationCount,}) {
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
          InkWell(
            onTap: (){
              if((selectedUserDTO.loggedUserProfile?.getProfilePhotoUrl()??'').isEmpty)return;
             goToFullImageView(selectedUserDTO.loggedUserProfile?.getProfilePhotoUrl());
            },
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: CachedNetworkImage(
                imageUrl: selectedUserDTO.loggedUserProfile?.getProfilePhotoUrl() ?? '',
                imageBuilder: (context, imageProvider) => Container(
                  width: Utils.DEFAULT_PROFILE_IMAGE_SIZE,
                  height: Utils.DEFAULT_PROFILE_IMAGE_SIZE,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                    image: DecorationImage(
                        image: imageProvider, fit: BoxFit.cover),
                  ),
                ),
                placeholder: (context, url) => SvgPicture.asset("assets/images/default_user.svg"),
                errorWidget: (context, url, error) => SvgPicture.asset("assets/images/default_user.svg"),
              ),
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
                  child: Text(selectedUserDTO.getFullName(),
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
                         // if (onClickAction != null) {onClickAction!()},
                        },
                        child: Text(
                          selectedUserDTO.phone ?? '',
                          style: CMEDTextUtils.itemSubtitleTextStyle,
                        ),
                      ),
                      InkWell(
                          onTap: () => {
                                //if (onClickAction != null) {onClickAction!()},
                              },
                          child: const SizedBox(
                            width: 4,
                          )),
                      Stack(
                        children: [
                          InkWell(
                            onTap: () => {
                             // if (onClickAction != null) {onClickAction!()},
                            },
                            child: const SizedBox(
                              width: 1,
                              height: 1,
                              // Icons.arrow_drop_down_outlined,
                              // color: CMEDColor.primaryColor,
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

  static void goToFullImageView(String? imageUrl,{bool? isFile = false}){
    Get.toNamed(FullImageView.PATH,
        arguments: [
          {
            FULL_IMAGE_URL:imageUrl
          },
          {
            IS_LOCAL_IAMGE:isFile??false
          }
        ]);
  }
}


const String FULL_IMAGE_URL = 'full_image_url';
const String IS_LOCAL_IAMGE = 'is_local_file';
