import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDWhiteIconElevatedButton extends StatefulWidget {
  String buttonText;
  double? width;
  double? height;
  Function onClickAction;
  IconData iconData;

  CMEDWhiteIconElevatedButton(this.buttonText, this.onClickAction,this.iconData,
      {Key? key, this.width, this.height})
      : super(key: key);

  @override
  State<CMEDWhiteIconElevatedButton> createState() =>
      _CMEDWhiteIconElevatedButtonState();
}

class _CMEDWhiteIconElevatedButtonState
    extends State<CMEDWhiteIconElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return _widget(context);
  }

  Widget _widget(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        //  primary:CMEDColor.whiteColor,
          shadowColor: CMEDColor.primaryColor,
          fixedSize:  Size(widget.width ?? 220, widget.height ?? 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10)),
      icon: Icon(
        widget.iconData,
        color:CMEDColor.primaryColor,
      ),
      onPressed: () {
        widget.onClickAction();
      },
      label:  Text(
       widget.buttonText,
        style: const TextStyle(fontSize: 14, color: CMEDColor.primaryColor,fontWeight: FontWeight.bold),
      ),
    );
  }
}
