

import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDWhiteElevatedButton extends StatefulWidget {
  String buttonText;
  double? width;
  double? height;
  bool? isEnable = true;
  Function onClickAction;
  Color? buttonBgColor;
  Color? buttonTextColor;
  CMEDWhiteElevatedButton(this.buttonText, this.onClickAction,{Key? key,this.width,this.height,this.buttonBgColor,this.buttonTextColor,this.isEnable}) :super(key: key);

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
      //  primary: (widget.isEnable ?? true)?(widget.buttonBgColor ?? CMEDColor.whiteColor):CMEDColor.disableColor,
         elevation: 4,
         shadowColor: (widget.isEnable ?? true)?CMEDColor.primaryColor:CMEDColor.disableColor,
         fixedSize:  Size(widget.width ?? 220, widget.height ?? 48),
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(30.0),
         ),
         padding: const EdgeInsets.symmetric(vertical: 10)
     ),
     onPressed: () =>{
       if(widget.isEnable ?? true) {
         widget.onClickAction()
       }else null
     },
     child: Text(widget.buttonText, style:  TextStyle(fontSize: 14,color: (widget.isEnable ?? true)?(widget.buttonTextColor ?? CMEDColor.primaryColor):CMEDColor.colorGray,fontWeight:  (widget.isEnable ?? true)?FontWeight.bold:FontWeight.normal),),
   );
  }
}
