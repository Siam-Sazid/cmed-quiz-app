
import 'package:flutter/material.dart';

import '../../../../utils/color_util.dart';

class ChildConsultantsCard extends StatefulWidget {
  String? label;
  String? asset;
  Function? onClickAction;

  ChildConsultantsCard(this.label, this.asset,
      {Key? key, this.onClickAction}) : super(key: key);

  @override
  State<ChildConsultantsCard> createState() => _ChildConsultantsCard();
}
class _ChildConsultantsCard extends State<ChildConsultantsCard> {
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
        child: Image.asset(width: 48, "assets/images/payment/ic_ekpay.png"),
      ),
    );
  }
}
