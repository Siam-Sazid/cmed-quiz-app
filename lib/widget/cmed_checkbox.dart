import 'package:flutter/material.dart';

import '../utils/color_util.dart';

class CMEDCheckbox extends StatefulWidget {
  String? label;
  bool isSelected;
  Color? textColor;
  double? textSize;
  Function? onClick;
   CMEDCheckbox(this.isSelected,{Key? key,this.label,this.textColor,this.textSize,this.onClick}) : super(key: key);

  @override
  State<CMEDCheckbox> createState() => _CMEDCheckboxState();
}

class _CMEDCheckboxState extends State<CMEDCheckbox> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children:<Widget> [
        const SizedBox(width: 2),
        Checkbox(
          value: widget.isSelected,
          onChanged: (bool? value) {
            setState(() {
              widget.isSelected = value ?? false;
              if(widget.onClick!=null){
                widget.onClick!(widget.isSelected);
              }
            });
          },
        ), //Ch
        const SizedBox(width: 0),
        InkWell(
          onTap: (){
            setState(() {
              widget.isSelected = !widget.isSelected;
              if(widget.onClick!=null){
                widget.onClick!(widget.isSelected);
              }
            });
          },
          child: Text(
            widget.label ??'',
            style: TextStyle(
                color: widget.textColor ?? CMEDColor.blackColor,
                fontSize: widget.textSize ?? 12,
                fontWeight: FontWeight.normal),
          ),
        ),
      ],

    );
  }
}
