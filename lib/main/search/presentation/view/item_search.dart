import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemSearch extends StatelessWidget {
  SearchDTO item;
  Function? onClickAction;

  ItemSearch(this.item, {Key? key, this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
      child: Card(
        elevation: 2,
        child: ListTile(
          onTap: () {
            if (onClickAction != null) {
              onClickAction!();
            }
          },
          isThreeLine: true,

          leading: _getLeadingWidget(),

          // trailing: const SizedBox(
          //     height: double.infinity,
          //     child: Icon(Icons.navigate_next, color: CMEDColor.blackColor)),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children:  [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  item.name ?? "",
                  style: const TextStyle(
                      color: CMEDColor.blackColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          subtitle: Padding(
            padding: const EdgeInsets.fromLTRB(0.0,8.0,0.0,0.0),
            child: Text(
              item.address ?? "" ,
              style: const TextStyle(color: CMEDColor.blackColor, fontSize: 14),
            ),
          ),
        ),
      ),
    );
  }

  Widget _getLeadingWidget() {
    return SizedBox(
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
        child: SvgPicture.asset(width: 48, "assets/images/search/medicine.svg"),
      ),
    );
  }
}
