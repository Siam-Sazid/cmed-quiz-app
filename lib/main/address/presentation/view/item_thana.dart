import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../prefkey/pref_key.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';

class ItemThana extends BaseStatefulWidget {
  final Upazila item;
  final List<Upazila> list;
  final Function? onItemSelected;

  ItemThana(this.item,this.list, {Key? key, this.onItemSelected}) : super(key: key);

  @override
  State<ItemThana> createState() => _ItemThanaState();
}

class _ItemThanaState extends State<ItemThana> {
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
            for(Upazila m in widget.list){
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
                  (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true
                      ? widget.item.nameEn
                      : widget.item.nameBn) ?? '',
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
