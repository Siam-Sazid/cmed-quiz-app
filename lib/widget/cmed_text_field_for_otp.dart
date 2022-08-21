import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../base/base_stateless_widget.dart';

class CMEDTextFieldForOtp extends BaseStatelessWidget {
 String hintText;
 TextEditingController? textEditingController;
 CMEDTextFieldForOtp(this.hintText, {Key? key,this.textEditingController,}) :super(key: key);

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
          TextFormField(
              textAlignVertical: TextAlignVertical.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              textAlign:TextAlign.center,
              controller: textEditingController,
              textInputAction: TextInputAction.next,
              style: const TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
              obscureText:false,
              decoration: InputDecoration(
                  hintText:hintText,
                  counterText: "",
                  border: InputBorder.none,
                  hintStyle: const TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
                  fillColor: CMEDColor.accentBackgroundColor,
                  filled: true))
        ],
      ),
    );
  }
}
