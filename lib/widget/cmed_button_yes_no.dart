import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_radio_button/group_radio_button.dart';

import '../prefkey/pref_key.dart';
import 'cmed_white_elevated_button.dart';

class CMEDButtonYesNo extends StatefulWidget {
  Function onSelectedItem;
  int? selectedValue;

  CMEDButtonYesNo(
      this.onSelectedItem,
      {Key? key,
      this.selectedValue})
      : super(key: key);

  @override
  State<CMEDButtonYesNo> createState() => _CMEDButtonYesNoState();
}

class _CMEDButtonYesNoState extends State<CMEDButtonYesNo> {

  @override
  Widget build(BuildContext context) {
    var isEn = getStorage.read(PrefKey.keyIsEnglishLanguageSelected);
    return Row(
      children: [
        Expanded(
          child: CMEDWhiteElevatedButton(
            'label_yes'.tr, () => {
              widget.selectedValue = 1,
              setState((){}),
              widget.onSelectedItem(1)
            },
            buttonTextColor: widget.selectedValue == 1 ? CMEDColor.whiteColor : CMEDColor.textFieldIconColor,
            buttonBgColor: widget.selectedValue == 1 ? CMEDColor.textFieldIconColor : Colors.white,
          ),
        ),
        const SizedBox(
          width: 8,
        ),
        Expanded(
          child: CMEDWhiteElevatedButton(
            'label_no'.tr, () => {
              widget.selectedValue = 0,
              setState((){}),
              widget.onSelectedItem(0)
            },
            buttonTextColor: widget.selectedValue == 0 ? CMEDColor.whiteColor : CMEDColor.textFieldIconColor,
            buttonBgColor: widget.selectedValue == 0 ? CMEDColor.colorRed : CMEDColor.whiteColor,
          ),
        ),
      ],
    );
  }
}
