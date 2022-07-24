import 'package:flutter/material.dart';

import '../utils/color_util.dart';

class CMEDCheckbox extends StatefulWidget {
  String? label;
  bool value;
   CMEDCheckbox(this.value,{Key? key,this.label}) : super(key: key);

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
          value: widget.value,
          onChanged: (bool? value) {
            setState(() {
              widget.value = value ?? false;
            });
          },
        ), //Ch
        const SizedBox(width: 2),
        InkWell(
          onTap: (){
            setState(() {
              widget.value = !widget.value;
            });
          },
          child: Text(
            widget.label ??'',
            style: const TextStyle(
                color: CMEDColor.blackColor,
                fontSize: 12,
                fontWeight: FontWeight.normal),
          ),
        ),
      ],

    );
  }
}
