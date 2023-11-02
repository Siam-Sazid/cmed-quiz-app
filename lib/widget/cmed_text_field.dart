import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CMEDTextField extends BaseStatelessWidget {
  String hintText;
  Icon? prefixIcon;
  Icon? suffixIcon;
  double? verticalMargin = 5;
  double? headingMargin = 2;
  TextEditingController? textEditingController;
  Function? onSaved;
  Function? onChanged;
  int? maxLines;
  int? maxLength;
  Function? onValidator;
  TextInputType? keyboardType;
  List<TextInputFormatter>? inputFormatters;
  bool? isReadOnly = false;
  AutovalidateMode? autovalidateMode;

  CMEDTextField(
    this.hintText, {
    Key? key,
    this.prefixIcon,
    this.suffixIcon,
    this.textEditingController,
    this.onSaved,
    this.onValidator,
    this.keyboardType,
    this.inputFormatters,
    this.verticalMargin,
    this.headingMargin,
    this.isReadOnly,
    this.onChanged,
    this.maxLines,
    this.maxLength,
    this.autovalidateMode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _entryField(context);
  }

  Widget _entryField(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: verticalMargin ?? 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: headingMargin ?? 2,
          ),
          TextFormField(
            readOnly: isReadOnly ?? false,
            keyboardType: keyboardType ?? TextInputType.text,
            inputFormatters: inputFormatters,
            textAlignVertical: TextAlignVertical.center,
            maxLines: maxLines,
            maxLength: maxLength,
            style: const TextStyle(
                color: CMEDColor.textFieldTextColor, fontSize: 14),
            obscureText: false,
            controller: textEditingController,
            onChanged: (value) {
              if (onChanged != null) {
                onChanged!(value);
              }
            },
            onSaved: (value) {
              if (onSaved != null) {
                onSaved!(value!);
              }
            },
            validator: (value) {
              if (onValidator != null) {
                return onValidator!(value);
              } else {
                return null;
              }
            },
            decoration: InputDecoration(
              hintText: hintText,
              errorMaxLines: 2,
              border: InputBorder.none,
              hintStyle: const TextStyle(
                  color: CMEDColor.textFieldHintColor, fontSize: 14),
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              fillColor: CMEDColor.textFieldColor,
              filled: true,
            ),
            autovalidateMode: autovalidateMode
          )
        ],
      ),
    );
  }
}
