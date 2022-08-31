import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';

class ItemSearch extends StatefulWidget {
  FacilityDTO item;
  Function? onClickAction;
  String defaultImagePath;

  ItemSearch(this.item,this.defaultImagePath, {Key? key, this.onClickAction}) : super(key: key);
  @override
  State<ItemSearch> createState() => _ItemSearch();
}

class _ItemSearch extends State<ItemSearch> {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(

        onTap: () {
          if (widget.onClickAction != null) {
            widget.onClickAction!();
          }
        },
        isThreeLine: true,
        leading: _getLeadingWidget(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.item.nameEn ?? "",
                style: const TextStyle(
                    color: CMEDColor.blackColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.fromLTRB(0.0,4.0,0.0,0.0),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              widget.item.address?.addressDetails?.getShowAbleAddress() ?? "" ,
              style: const TextStyle(color: CMEDColor.blackColor, fontSize: 12),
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
        child: SvgPicture.asset(width: 48, widget.defaultImagePath),
      ),
    );
  }

}
