import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CMEDTextField extends StatefulWidget {
  String hintText;
  Icon? prefixIcon;
  Icon? suffixIcon;
  TextEditingController? controller = TextEditingController();

  CMEDTextField(this.hintText, {Key? key, this.prefixIcon, this.suffixIcon,this.controller}) :super(key: key);

  @override
  State<CMEDTextField> createState() => _CMEDTextFieldState();
}

class _CMEDTextFieldState extends State<CMEDTextField> {
  @override
  Widget build(BuildContext context) {
    return _entryField(context);
  }


  Widget _entryField(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:  <Widget>[
         const SizedBox(
            height: 2,
          ),
          TextField(
              textAlignVertical: TextAlignVertical.center,
              style: const TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
              obscureText:false,
              controller: widget.controller,
              decoration: InputDecoration(
                  hintText:widget.hintText,
                  border: InputBorder.none,
                  hintStyle: const TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
                  prefixIcon: widget.prefixIcon,
                  suffixIcon: widget.suffixIcon,
                  fillColor: CMEDColor.accentBackgroundColor,
                  filled: true,
                 ),
         )
        ],
      ),
    );
  }

}
