import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';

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
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 4),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: () => {
            if (widget.onClickAction != null) {widget.onClickAction!()},
          },
          child: Row(
            children: [
              Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                      width: 48,
                     widget.defaultImagePath)),
              Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text( widget.item.nameEn ?? "",
                              style: CMEDTextUtils.itemTitleTextStyle),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text(
                            widget.item.address?.addressDetails?.getShowAbleAddress() ?? "" ,
                            style: CMEDTextUtils.itemSubtitleTextStyle,
                          ),
                        ),

                      ],
                    ),
                  )),

            ],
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
