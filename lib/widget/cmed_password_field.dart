import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDPasswordField extends StatefulWidget {
  String hintText;
  Icon? prefixIcon;
  Icon? suffixIcon;
  bool isPassword = true;
  TextEditingController? controller;

  CMEDPasswordField(this.hintText, {Key? key, this.prefixIcon, this.suffixIcon,this.controller})
      : super(key: key);

  @override
  State<CMEDPasswordField> createState() => _CMEDPasswordFieldState();
}

class _CMEDPasswordFieldState extends State<CMEDPasswordField> {
  @override
  Widget build(BuildContext context) {
    return _entryField(context);
  }

  Widget _entryField(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(
            height: 2,
          ),
          TextFormField(
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(
                  color: CMEDColor.textFieldTextColor, fontSize: 14),
              obscureText: widget.isPassword,
              controller: widget.controller,
              decoration: InputDecoration(
                  hintText: widget.hintText,
                  border: InputBorder.none,
                  hintStyle: const TextStyle(
                      color: CMEDColor.textFieldHintColor, fontSize: 14),
                  prefixIcon: widget.prefixIcon,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        widget.isPassword = !widget.isPassword;
                      });
                    },
                    icon: Icon(widget.isPassword
                        ? Icons.visibility_off
                        : Icons.visibility,color: CMEDColor.textFieldIconColor,),
                  ),
                  fillColor: CMEDColor.accentBackgroundColor,
                  filled: true))
        ],
      ),
    );
  }
}
