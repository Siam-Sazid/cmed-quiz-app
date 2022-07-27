import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemServiceCard extends StatefulWidget {
  String? label;
  String? subTitle;
  String? asset;
  Function? onClickAction;

  ItemServiceCard(this.label, this.asset, {Key? key,this.subTitle,this.onClickAction}) : super(key: key);

  @override
  State<ItemServiceCard> createState() => _ItemServiceCardState();
}

class _ItemServiceCardState extends State<ItemServiceCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 125,
      height: 135,
      child: Card(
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
              mainAxisAlignment: MainAxisAlignment.center,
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
                  overflow: TextOverflow.ellipsis,
                    style:
                        const TextStyle(fontSize: 12, color: CMEDColor.blackColor),maxLines: 1,),
                Text(widget.subTitle ?? "",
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
