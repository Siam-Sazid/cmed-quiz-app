import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/doctor_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_checkbox.dart';
import 'package:flutter/material.dart';
import '../../../../utils/text_utils.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';


class ItemMasterData extends StatelessWidget {
  final MasterDataDTO masterDataItem;
  Function? onClickAction;

  ItemMasterData(this.masterDataItem, {this.onClickAction, }) ;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: CMEDColor.accentBackgroundColor, borderRadius: BorderRadius.circular(8)),
      child: Text(masterDataItem.labelEn ?? 'N/A'),
    );
  }
}
