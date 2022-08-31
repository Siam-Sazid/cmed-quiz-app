import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../utils/color_util.dart';
import '../../utils/text_utils.dart';
import '../cmed_text_field.dart';

class HeightInputDialogView extends BaseStatefulWidget {
  GlobalKey<FormState>? formKey;
  TextInputType? keyboardType;
  List<TextInputFormatter>? inputFormatters;
  TextEditingController? textEditingController;
  Function? onSaved;
  Function? onValidator;
  Function? onClickButton;


  HeightInputDialogView(
      {Key? key, this.formKey, this.keyboardType, this.inputFormatters,this.onSaved,this.onValidator,this.onClickButton,this.textEditingController}) : super(key: key);

  @override
  State<HeightInputDialogView> createState() => _HeightInputDialogViewState();
}

class _HeightInputDialogViewState extends State<HeightInputDialogView> {
  bool isFeetInchInput = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.whiteColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(
              height: 8.0,
            ),
            Text(
              isFeetInchInput
                  ? 'Measurement in Feet-Inch'
                  : 'Measurement in Centimeter',
              style: const TextStyle(
                color: CMEDColor.primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            Form(
                key: widget.formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: CMEDTextField('Feet',
                  textEditingController: widget.textEditingController,
                  onValidator: widget.onValidator,
                  onSaved:  widget.onSaved,
                  keyboardType:  widget.keyboardType,
                  inputFormatters:  widget.inputFormatters,)),
            const SizedBox(
              height: 16.0,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  vertical: 0.0, horizontal: 2.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_save'.tr,
                          () =>
                      {
                        if (widget.onClickButton != null){widget.onClickButton!(),},
                        Get.back()
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 12.0,
                  ),
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_cancel'.tr,
                          () =>
                      {
                        Get.back()
                      },
                      buttonTextColor: CMEDColor.colorRed,
                    ),
                  ),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }
}
