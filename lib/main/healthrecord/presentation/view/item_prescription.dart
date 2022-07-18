import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemPrescription extends StatelessWidget {
  PrescriptionDTO item;
  Function? onClickAction;

  ItemPrescription(this.item, {Key? key, this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
      child: Card(
        color: CMEDColor.cardBgColor,
        shadowColor: CMEDColor.primaryColor,
        elevation: 2,
        child: ListTile(
          onTap: () {
            if (onClickAction != null) {
              onClickAction!();
            }
          },
          isThreeLine: true,
          leading: _getLeadingWidget(),
          trailing: const SizedBox(
              height: double.infinity,
              child: Icon(Icons.navigate_next, color: CMEDColor.blackColor)),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children:  [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.patientName ?? "",
                  style: const TextStyle(
                      color: CMEDColor.blackColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          subtitle: Text(
            "${item.prescribeDate ?? ''}" ,
            style: const TextStyle(color: CMEDColor.blackColor, fontSize: 10),
          ),
        ),
      ),
    );
  }

  Widget _getLeadingWidget() {
    return SizedBox(
      height: double.infinity,
      child: SvgPicture.asset(width: 48, "assets/images/healthrecord/ic_prescription_rx.svg"),
    );
  }
}
