import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/widget/marquee_widget.dart';
import 'package:flutter/material.dart';

import '../utils/color_util.dart';

class CMEDCheckbox extends BaseStatefulWidget {
  String? label;
  bool isSelected;
  bool isMarqueeTitle;
  Color? textColor;
  double? textSize;
  Function? onChecked;
  CMEDCheckbox(this.isSelected,{Key? key,this.label,this.textColor,this.textSize,this.onChecked, this.isMarqueeTitle = false}) : super(key: key);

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
          activeColor: widget.textColor,
          onChanged: (bool? value) {
            setState(() {
              widget.isSelected = value ?? false;
              if(widget.onChecked!=null){
                widget.onChecked!(widget.isSelected);
              }
            });
          },
        ), //Ch
        const SizedBox(width: 0),
        widget.isMarqueeTitle ?
        Expanded(
          child: MarqueeWidget(
            child: InkWell(
              onTap: (){
                setState(() {
                  widget.isSelected = !widget.isSelected;
                  if(widget.onChecked!=null){
                    widget.onChecked!(widget.isSelected);
                  }
                });
              },
              child: Visibility(
                visible: widget.label != null,
                child: Text(
                  widget.label ??'',
                  style: TextStyle(
                      color: widget.textColor ?? CMEDColor.blackColor,
                      fontSize: widget.textSize ?? 12,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ),
          ),
        ):
        InkWell(
          onTap: (){
            setState(() {
              widget.isSelected = !widget.isSelected;
              if(widget.onChecked!=null){
                widget.onChecked!(widget.isSelected);
              }
            });
          },
          child: Visibility(
            visible: widget.label != null,
            child: Text(
              widget.label ??'',
              style: TextStyle(
                  color: widget.textColor ?? CMEDColor.blackColor,
                  fontSize: widget.textSize ?? 12,
                  fontWeight: FontWeight.normal),
            ),
          ),
        ),
      ],

    );
  }
}
