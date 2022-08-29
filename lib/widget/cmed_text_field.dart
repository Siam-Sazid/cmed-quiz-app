import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDTextField extends BaseStatelessWidget {
  String hintText;
  Icon? prefixIcon;
  Icon? suffixIcon;
  TextEditingController? textEditingController;
  Function? onSaved;
  Function? onValidator;
  TextInputType? inputType;

  CMEDTextField(
    this.hintText, {
    Key? key,
    this.prefixIcon,
    this.suffixIcon,
    this.textEditingController,
    this.onSaved,
    this.onValidator,
    this.inputType,
  }) : super(key: key);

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
            obscureText: false,
            controller: textEditingController,
            onSaved: (value) {
              if (onSaved != null) {
                onSaved!(value!);
              }
            },
            keyboardType: inputType,
            validator: (value){
              if(onValidator!=null){
                return onValidator!(value);
              }else {
                return null;
              }
            } ,
            decoration: InputDecoration(
              hintText: hintText,
              errorMaxLines: 2,
              border: InputBorder.none,
              hintStyle: const TextStyle(
                  color: CMEDColor.textFieldHintColor, fontSize: 14),
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              fillColor: CMEDColor.accentBackgroundColor,
              filled: true,
            ),
          )
        ],
      ),
    );
  }
}
