import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DrawerMenuItem extends StatefulWidget {
  String? title;
  String? subTitle;
  String? asset;
  int? notificationCount;
  Function? onClickAction;
  String? notificationCountText;

  DrawerMenuItem(this.title, this.asset,
      {Key? key, this.subTitle, this.onClickAction,this.notificationCount})
      : super(key: key) {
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
  State<DrawerMenuItem> createState() => _DrawerMenuItemState();
}

class _DrawerMenuItemState extends State<DrawerMenuItem> {

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0,horizontal: 8),
      child: Card(
        shadowColor: CMEDColor.primaryColor,
        elevation: 2,
        child: InkWell(
          splashColor: CMEDColor.accentBackgroundColor,
          onTap: () {
            if (widget.onClickAction != null) {
              widget.onClickAction!();
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children:  [
                Stack(
                  children: [
                    SvgPicture.asset(
                        width: 36,
                        widget.asset ?? "assets/images/home/home_payment.svg"),

                    Visibility(
                      visible: widget.notificationCount != null && widget.notificationCount! > 0,
                      child: Positioned(
                          top: 1.0,
                          right: 1.0,
                          child: CircleAvatar(
                              radius: 8,
                              backgroundColor: Colors.red,
                              child: Center(
                                  child: Text(
                                    widget.notificationCountText??'',
                                    style: const TextStyle(
                                        color: CMEDColor.whiteColor, fontSize: 8),
                                  )))),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text(widget.title ?? "",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12, color: CMEDColor.blackColor)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
