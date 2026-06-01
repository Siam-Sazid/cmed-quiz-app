import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDPrimaryElevatedButton extends StatefulWidget {
  String buttonText;
  double? width;
  double? height;
  Function onClickAction;
  Color? buttonBgColor;
  Color? buttonTextColor;
  double? fontSize;
  FontWeight? fontWeight;

  CMEDPrimaryElevatedButton(this.buttonText, this.onClickAction,
      {Key? key,
      this.width,
      this.height,
      this.buttonBgColor,
      this.buttonTextColor,
      this.fontSize,
      this.fontWeight})
      : super(key: key);

  @override
  State<CMEDPrimaryElevatedButton> createState() =>
      _CMEDPrimaryElevatedButtonState();
}

class _CMEDPrimaryElevatedButtonState extends State<CMEDPrimaryElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return _widget(context);
  }

  Widget _widget(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        //  primary: widget.buttonBgColor ?? CMEDColor.primaryColor,
          shadowColor: CMEDColor.whiteColor,
          fixedSize: Size(widget.width ?? 220, widget.height ?? 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10)),
      onPressed: () {
        widget.onClickAction();
      },
      child: Text(
        widget.buttonText,
        style: TextStyle(
            fontSize: widget.fontSize ?? 16,
            color: widget.buttonTextColor ?? CMEDColor.whiteColor,
            fontWeight: widget.fontWeight ?? FontWeight.normal),
      ),
    );
  }
}
