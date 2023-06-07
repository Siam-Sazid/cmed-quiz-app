import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemHomeHeaderCard extends StatefulWidget {
  String? label;
  String? subTitle;
  String? leftAsset;
  String? rightAsset;
  Function? onClickAction;

  ItemHomeHeaderCard(this.label, this.leftAsset,this.rightAsset,
      {Key? key, this.subTitle, this.onClickAction})
      : super(key: key);

  @override
  State<ItemHomeHeaderCard> createState() => _ItemHomeHeaderCardState();
}

class _ItemHomeHeaderCardState extends State<ItemHomeHeaderCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 130,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        shadowColor: CMEDColor.primaryColor,
        child: InkWell(
          splashColor: CMEDColor.accentBackgroundColor,
          onTap: () {
            if (widget.onClickAction != null) {
              widget.onClickAction!();
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.0, vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 4,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                        width: 40,
                        height:40.0,
                        widget.leftAsset ?? "assets/images/home/home_payment.svg"),
                    SvgPicture.asset(
                        width: 40,
                        widget.rightAsset ?? "assets/images/home/home_payment.svg"),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text(widget.label ?? "",
                      maxLines: 2,
                      style: const TextStyle(
                          fontSize: 12, color: CMEDColor.blackColor)),
                ),
                const SizedBox(
                  height: 4,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text(widget.subTitle ?? "",
                      style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                          color: CMEDColor.blackColor)),
                ),
                const SizedBox(
                  height: 4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
