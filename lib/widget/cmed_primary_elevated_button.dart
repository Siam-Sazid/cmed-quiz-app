

import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDPrimaryElevatedButton extends StatefulWidget {
  String buttonText;
  double? width;
  double? height;
  Function onClickAction;
  CMEDPrimaryElevatedButton(this.buttonText, this.onClickAction,{Key? key,this.width,this.height}) :super(key: key);

  @override
  State<CMEDPrimaryElevatedButton> createState() => _CMEDPrimaryElevatedButtonState();
}

class _CMEDPrimaryElevatedButtonState extends State<CMEDPrimaryElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return _widget(context);
  }

  Widget _widget(BuildContext context) {
   return ElevatedButton(
     style: ElevatedButton.styleFrom(
         primary:CMEDColor.primaryColor,
         shadowColor: CMEDColor.whiteColor,
         fixedSize:  Size(widget.width ?? 220, widget.height ?? 48),
         shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(30.0),
         ),
         padding: const EdgeInsets.symmetric(vertical: 10)
     ),
     onPressed: () {
       widget.onClickAction();
     },
     child: Text(widget.buttonText, style: const TextStyle(fontSize: 18,color: CMEDColor.whiteColor),),
   );
  }
}
