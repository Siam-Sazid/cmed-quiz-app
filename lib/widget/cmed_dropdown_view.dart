import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import '../main/sidemenu/menu_dashboard_page.dart';
import '../prefkey/pref_key.dart';

class CMEDDropdownWidget extends StatefulWidget {
  final String? dropdownTitle;
  final List<MasterDataDTO> items;
  final EdgeInsetsGeometry? padding;

  final Function? onItemSelected;
  Color? color;
  Color? borderColor;
  bool? isShowBorder = false;
  double? width;

  CMEDDropdownWidget(this.items, {Key? key, this.dropdownTitle, this.onItemSelected, this.color, this.borderColor, this.isShowBorder, this.width, this.padding}) : super(key: key);

  @override
  State<CMEDDropdownWidget> createState() => _CMEDDropdownWidgetState();
}

class _CMEDDropdownWidgetState extends State<CMEDDropdownWidget> {
  MasterDataDTO? selectedValue;

  @override
  Widget build(BuildContext context) {
    widget.color ??= CMEDColor.textFieldColor;
    if (widget.borderColor == null) widget.color = CMEDColor.textFieldColor;
    return Padding(
      padding: widget.padding??EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
      child: Center(
        child: DropdownButtonHideUnderline(
          child: DropdownButton2(
            hint: Text(
              widget.dropdownTitle ?? "",
              style: const TextStyle(fontSize: 14, color: Colors.black),
            ),
            items: widget.items
                .map((item) => DropdownMenuItem<MasterDataDTO>(
                      value: item,
                      child: Text(
                        getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? item.labelEn ?? '' : item.labelBn ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ))
                .toList(),
            value: selectedValue,
            onChanged: (value) {
              setState(() {
                selectedValue = value as MasterDataDTO;
                if (widget.onItemSelected != null) {
                  widget.onItemSelected!(selectedValue);
                }
              });
            },
            // buttonHeight: 50,
            buttonWidth: widget.width ?? MediaQuery.of(context).size.width,
            // itemHeight: 40,
            buttonElevation: widget.isShowBorder ?? false ? 2 : 0,
            dropdownElevation: 8,
            offset: const Offset(0, 0),
            buttonPadding: const EdgeInsets.only(left: 14, right: 14),
            buttonDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.isShowBorder ?? false ? 1 : 0),
              border: Border.all(
                color: widget.borderColor ?? CMEDColor.textFieldColor,
              ),
              color: widget.color ?? CMEDColor.textFieldColor,
            ),
          ),
        ),
      ),
    );
  }
}
