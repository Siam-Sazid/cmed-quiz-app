import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemMeasurementCard extends StatefulWidget {
  String? label;
  String? subTitle;
  String? asset;
  Function? onClickAction;

  ItemMeasurementCard(this.label, this.asset, {Key? key,this.subTitle,this.onClickAction}) : super(key: key);

  @override
  State<ItemMeasurementCard> createState() => _ItemMeasurementCard();
}

class _ItemMeasurementCard extends State<ItemMeasurementCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 130,
      child: Card(
        color: CMEDColor.cardBgColor,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        shadowColor: CMEDColor.primaryColor,
        child: InkWell(
          splashColor: CMEDColor.accentBackgroundColor,
          onTap: (){
            if(widget.onClickAction!=null) {
              widget.onClickAction!();
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 4,
                ),
                SvgPicture.asset(
                    width: 48,
                    widget.asset ?? "assets/images/home/home_payment.svg",
                    semanticsLabel: widget.label ?? "label"),
                const SizedBox(
                  height: 4,
                ),
                Text(widget.label ?? "",
                    textAlign: TextAlign.center,
                    style:
                        const TextStyle(fontSize: 12, color: CMEDColor.blackColor)),

                const SizedBox(
                  height: 8,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
