import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:flutter/material.dart';

import '../../../prefkey/pref_key.dart';
import '../../../utils/color_util.dart';
import '../../../utils/text_utils.dart';
import '../../sidemenu/menu_dashboard_page.dart';
import '../domain/dto/master_data_dto.dart';

class ItemMasterData extends BaseStatefulWidget {
  final MasterDataDTO item;
  final List<MasterDataDTO> list;
  final Function? onItemSelected;

  ItemMasterData(this.item,this.list, {Key? key, this.onItemSelected}) : super(key: key);

  @override
  State<ItemMasterData> createState() => _ItemMasterDataState();
}

class _ItemMasterDataState extends State<ItemMasterData> {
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
            for(MasterDataDTO m in widget.list){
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
                  getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? widget.item.labelEn ?? '' : widget.item.labelBn ?? '',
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
