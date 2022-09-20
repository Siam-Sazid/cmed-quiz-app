import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class DrawerMenuItem extends StatefulWidget {
  String? title;
  String? asset;
  int? notificationCount;
  bool? isLanguageItem;
  bool? isEnglishLanguage;
  bool? isVersionCode;
  Function? onClickAction;
  String? notificationCountText;

  DrawerMenuItem(this.title, this.asset,
      {Key? key, this.onClickAction,this.notificationCount,this.isLanguageItem,this.isEnglishLanguage,this.isVersionCode = false })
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
    if(isLanguageItem??false) {
      isEnglishLanguage ??= true;
      isEnglishLanguage ?? false ? title = 'label_english'.tr : title = 'label_bangla'.tr;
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
            if(widget.isLanguageItem ?? false){
              setState(() {
               widget.isEnglishLanguage??false? widget.title = 'label_bangla'.tr:widget.title = 'label_english'.tr;
               widget.isEnglishLanguage = !widget.isEnglishLanguage!;
              });
            }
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
                    Visibility(
                      visible: widget.asset!=null && !widget.isVersionCode!,
                      child: SvgPicture.asset(
                          width: 36,
                          widget.asset ?? "assets/images/home/home_payment.svg"),
                    ),

                    Visibility(
                      visible: widget.asset!=null && widget.isVersionCode!,
                      child: Image.asset(
                          width: 36,
                          widget.asset ?? "assets/images/home/home_payment.svg"),
                    ),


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

                Visibility(
                  visible: widget.isLanguageItem ?? false,
                  child: Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: SvgPicture.asset(
                          width: 16,
                          "assets/images/language.svg"),
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
