import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class CMEDDropdownForGenderWidget extends StatefulWidget {
  final String? dropdownTitle;
  final List<DropdownItemForGender> items;

  final Function? onItemSelected;
  Color? color;
  Color? borderColor;
  bool? isShowBorder = false;
  double? width;

  CMEDDropdownForGenderWidget(
      this.items,
      {Key? key,
        this.dropdownTitle,
        this.onItemSelected,
        this.color,
        this.borderColor,
        this.isShowBorder,
        this.width
      })
      : super(key: key);

  @override
  State<CMEDDropdownForGenderWidget> createState() => _CMEDDropdownForGenderWidget();
}

class _CMEDDropdownForGenderWidget extends State<CMEDDropdownForGenderWidget> {
  DropdownItemForGender? selectedValue;

  @override
  Widget build(BuildContext context) {
    widget.color ??= CMEDColor.accentBackgroundColor;
    if (widget.borderColor == null) widget.color = CMEDColor.accentBackgroundColor;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
      child: Center(
        child: DropdownButtonHideUnderline(
          child: DropdownButton2(
            hint: Text(
              widget.dropdownTitle ??"",
              style: const TextStyle(fontSize: 14, color: Colors.black),
            ),
            items: widget.items
                .map((item) => DropdownMenuItem<DropdownItemForGender>(
              value: item,
              child: Text(
                item.label,
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ))
                .toList(),
            value: selectedValue,
            onChanged: (value) {
              setState(() {
                selectedValue = value as DropdownItemForGender;
                if(widget.onItemSelected!=null) {
                  widget.onItemSelected!(selectedValue);
                }
              });
            },
            // buttonHeight: 50,
            buttonWidth:widget.width ?? MediaQuery.of(context).size.width,
            // itemHeight: 40,
            buttonElevation: widget.isShowBorder??false?2:0,
            dropdownElevation: 8,
            offset: const Offset(0, 0),
            buttonPadding: const EdgeInsets.only(left: 14, right: 14),
            buttonDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.isShowBorder??false ? 1 : 0),
              border: Border.all(
                color: widget.borderColor ?? CMEDColor.accentBackgroundColor,
              ),
              color: widget.color ?? CMEDColor.accentBackgroundColor,
            ),
          ),
        ),
      ),
    );
  }
}

class  DropdownItemForGender{
  String label;
  String? labelBn;
  int index;
  DropdownItemForGender(this.label,this.index,{ this.labelBn});
}