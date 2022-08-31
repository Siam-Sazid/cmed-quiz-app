import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';

import '../domain/dto/master_data_dto.dart';

class ItemMasterData extends BaseStatelessWidget {
  final MasterDataDTO item;
  final Function? onItemSelected;

  ItemMasterData(this.item, {Key? key,this.onItemSelected}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: item.isSelected ?? false ?CMEDColor.selectedItemColor:CMEDColor.whiteColor,
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      width: MediaQuery.of(context).size.width,
      child: InkWell(
        onTap: ()=>{
          if(onItemSelected!=null){
            onItemSelected!(item)
          },
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: Text(
                  item.labelEn??'',style: CMEDTextUtils.listItemTextStyle,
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
