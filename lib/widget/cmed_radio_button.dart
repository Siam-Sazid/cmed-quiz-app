import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:group_radio_button/group_radio_button.dart';

class CMEDRadioButton extends StatefulWidget {

   Function onSelectedItem;
   List<RadioItem> radioItems = [];
   TextEditingController? textEditingController;
   bool? isHorizontal = false;
   bool? isSelectDefaultValue = false;


  CMEDRadioButton(this.onSelectedItem,this.radioItems,{Key? key, this.textEditingController,this.isHorizontal,this.isSelectDefaultValue}) : super(key: key);

  @override
  State<CMEDRadioButton> createState() => _CMEDRadioButtonState();
}

class _CMEDRadioButtonState extends State<CMEDRadioButton> {
  RadioItem? _selectedValue = RadioItem('');
  @override
  Widget build(BuildContext context) {
    if(widget.isSelectDefaultValue !=null  && widget.isSelectDefaultValue!) {
      _selectedValue ??= widget.radioItems[0];
    }
    return RadioGroup<RadioItem>.builder(
      direction: widget.isHorizontal ?? false?Axis.horizontal:Axis.vertical,
      groupValue: _selectedValue!,
      horizontalAlignment: MainAxisAlignment.spaceEvenly,
      onChanged: (value) =>
          setState(() {
            _selectedValue = value!;

            widget.onSelectedItem(value);
            if (kDebugMode) {
              print("selectedValue: ${value.label} value: ${value.value}");
            }
          }),
      items: widget.radioItems,
      textStyle: const TextStyle(
          fontSize: 14,
          color: CMEDColor.blackColor
      ),
      itemBuilder: (item) =>
          RadioButtonBuilder(
            item.label,
          ),
      activeColor: CMEDColor.primaryColor,
    );
  }
}

class  RadioItem{
  String label;
  String? labelBn;
  int? value;
  RadioItem(this.label,{ this.labelBn,this.value});
}
