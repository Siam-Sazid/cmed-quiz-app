import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemPayment extends StatefulWidget {
  String? label;
  String? asset;
  Function? onClickAction;

  ItemPayment(this.label, this.asset,
      {Key? key, this.onClickAction}) : super(key: key);

  @override
  State<ItemPayment> createState() => _ItemPayment();
}
class _ItemPayment extends State<ItemPayment> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Card(
        elevation: 2,
        child: ListTile(
          onTap: () {
            if (widget.onClickAction != null) {
              widget.onClickAction!();
            }
          },

          leading: _getLeadingWidget(),

          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children:  [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.label  ?? "",
                  style: const TextStyle(
                      color: CMEDColor.blackColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(
                height: 8,
              )
            ],
          ),

        ),
      ),
    );
  }

  Widget _getLeadingWidget() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: SizedBox(
         height: 56,
         width: 56,
        child: Card(
            elevation: 2,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),

          color: CMEDColor.accentBackgroundColor,
          // height: double.infinity,
          child: SvgPicture.asset(width: 48, "assets/images/home/ic_ekpay.svg"),
        ),
      ),
    );
  }
}
