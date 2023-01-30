import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:group_radio_button/group_radio_button.dart';

import '../prefkey/pref_key.dart';

class CMEDRadioButton extends StatefulWidget {
  Function onSelectedItem;
  List<MasterDataDTO> radioItems = [];
  TextEditingController? textEditingController;
  bool? isHorizontal = false;
  bool? isSelectDefaultValue = false;
  int? selectedItemPosition;

  CMEDRadioButton(this.onSelectedItem, this.radioItems,
      {Key? key,
      this.textEditingController,
      this.isHorizontal,
      this.isSelectDefaultValue,
      this.selectedItemPosition})
      : super(key: key);

  @override
  State<CMEDRadioButton> createState() => _CMEDRadioButtonState();
}

class _CMEDRadioButtonState extends State<CMEDRadioButton> {
  MasterDataDTO? _selectedValue;
  String label = '';

  @override
  Widget build(BuildContext context) {
    var isEn = getStorage.read(PrefKey.keyIsEnglishLanguageSelected);
    if (widget.isSelectDefaultValue != null && widget.isSelectDefaultValue!) {
      _selectedValue ??= widget.radioItems[0];
    } else if (widget.selectedItemPosition != null) {
      _selectedValue ??= widget.radioItems[widget.selectedItemPosition!];
    } else {
      _selectedValue ??= MasterDataDTO(labelEn: '', value: -1);
    }

    return RadioGroup<MasterDataDTO>.builder(
      direction: widget.isHorizontal ?? false ? Axis.horizontal : Axis.vertical,
      groupValue: _selectedValue!,
      horizontalAlignment: MainAxisAlignment.spaceEvenly,
      onChanged: (value) => setState(() {
        _selectedValue = value!;
        widget.onSelectedItem(value);
        if (kDebugMode) {
          print("selectedValue: ${value.labelEn} value: ${value.value}");
        }
      }),
      items: widget.radioItems,
      textStyle: const TextStyle(fontSize: 14, color: CMEDColor.blackColor),
      itemBuilder: (item) => RadioButtonBuilder((isEn) ?? true ? item.labelEn ?? '' : item.labelBn ?? '',
      ),
      activeColor: CMEDColor.primaryColor,
    );
  }
}
