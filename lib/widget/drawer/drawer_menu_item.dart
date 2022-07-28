import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DrawerMenuItem extends StatefulWidget {
  String? title;
  String? subTitle;
  String? asset;
  Function? onClickAction;

  DrawerMenuItem(this.title, this.asset,
      {Key? key, this.subTitle, this.onClickAction})
      : super(key: key);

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
                SvgPicture.asset(
                    width: 32,
                    widget.asset ?? "assets/images/home/home_payment.svg"),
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
