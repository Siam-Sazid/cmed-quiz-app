import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';

class CMEDPasswordField extends StatelessWidget {
  String hintText;
  Icon? prefixIcon;
  Icon? suffixIcon;
  bool? isPasswordHidden;
  TextEditingController? textEditingController;
  Function? onSaved;
  Function? onValidator;
  Function? showHidePassword;
  CMEDPasswordField(this.hintText, {Key? key, this.prefixIcon, this.suffixIcon,this.textEditingController,this.onSaved,this.onValidator,this.showHidePassword,this.isPasswordHidden})
      : super(key: key);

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
              obscureText: isPasswordHidden ?? true,
              controller: textEditingController,
              onSaved: (value) {
                if (onSaved != null) {
                  onSaved!(value!);
                }
              },
              validator: (value){
                if(onValidator!=null){
                  return onValidator!(value);
                }else {
                  return null;
                }
              } ,
              decoration: InputDecoration(
                  hintText: hintText,
                  border: InputBorder.none,
                  hintStyle: const TextStyle(
                      color: CMEDColor.textFieldHintColor, fontSize: 14),
                  prefixIcon: prefixIcon,
                  suffixIcon: IconButton(
                    onPressed: () {
                      if(showHidePassword!=null){
                       showHidePassword!();
                      }
                    },
                    icon: Icon(isPasswordHidden ?? true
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
