

import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDWhiteElevatedButton extends StatefulWidget {
  String buttonText;
  double? width;
  double? height;
  Function onClickAction;
  Color? buttonBgColor;
  Color? buttonTextColor;
  CMEDWhiteElevatedButton(this.buttonText, this.onClickAction,{Key? key,this.width,this.height,this.buttonBgColor,this.buttonTextColor}) :super(key: key);

  @override
  State<CMEDWhiteElevatedButton> createState() => _CMEDWhiteElevatedButtonState();
}

class _CMEDWhiteElevatedButtonState extends State<CMEDWhiteElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return _widget(context);
  }

  Widget _widget(BuildContext context) {
   return ElevatedButton(
     style: ElevatedButton.styleFrom(
         primary: widget.buttonBgColor ?? CMEDColor.whiteColor,
         elevation: 4,
         shadowColor: CMEDColor.primaryColor,
         fixedSize:  Size(widget.width ?? 220, widget.height ?? 48),
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(30.0),
         ),
         padding: const EdgeInsets.symmetric(vertical: 10)
     ),
     onPressed: () {
       widget.onClickAction();
     },
     child: Text(widget.buttonText, style:  TextStyle(fontSize: 14,color: widget.buttonTextColor ?? CMEDColor.primaryColor,fontWeight: FontWeight.bold),),
   );
  }
}
