import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ItemScreeringRecordHome extends StatefulWidget {
  String? title;
  String? subTitle;
  String? asset;
  Function? onClickAction;

  ItemScreeringRecordHome(this.title, this.asset,
      {Key? key, this.subTitle, this.onClickAction})
      : super(key: key);

  @override
  State<ItemScreeringRecordHome> createState() => _ItemScreeringRecordHomeState();
}

class _ItemScreeringRecordHomeState extends State<ItemScreeringRecordHome> {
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
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children:  [
                SvgPicture.asset(
                    width: 48,
                    widget.asset ?? "assets/images/home/home_payment.svg"),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(widget.title ?? "",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                              fontSize: 14, color: CMEDColor.blackColor))
                    ),
                   const SizedBox(height: 8,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(widget.subTitle ?? "",
                          style: const TextStyle(
                              fontWeight: FontWeight.normal,
                              fontSize: 12, color: CMEDColor.blackColor)),
                    ),
                  ],
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
