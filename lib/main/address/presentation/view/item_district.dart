import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:flutter/material.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';

class ItemDistrict extends BaseStatefulWidget {
  final District item;
  final List<District> list;
  final Function? onItemSelected;

  ItemDistrict(this.item,this.list, {Key? key, this.onItemSelected}) : super(key: key);

  @override
  State<ItemDistrict> createState() => _ItemDistrictState();
}

class _ItemDistrictState extends State<ItemDistrict> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.item.isSelected ?? false
          ? CMEDColor.selectedItemColor
          : CMEDColor.whiteColor,
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      width: MediaQuery.of(context).size.width,
      child: InkWell(
        onTap: () => {
          setState(() {
            for(District m in widget.list){
              m.isSelected = false;
            }
            widget.item.isSelected = true;
          }),
          if (widget.onItemSelected != null)
            {widget.onItemSelected!(widget.item)},
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: Text(
                  widget.item.nameEn ?? '',
                  style: CMEDTextUtils.listItemTextStyle,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
