import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/text_utils.dart';
import '../../../../utils/toast_utils.dart';

class HeightInputDialogView extends BaseStatefulWidget {
  GlobalKey<FormState>? formKey;
  Function? onFeetSaved;
  Function? onFeetValidator;
  Function? onInchSaved;
  Function? onInchValidator;
  Function? onCentimeterSaved;
  Function? onCentimeterValidator;
  Function? onClickButton;
  TextEditingController? heightInCmController;
  TextEditingController? heightFtController;
  TextEditingController? heightInchController;

  HeightInputDialogView({
    Key? key,
    this.formKey,
    this.onFeetSaved,
    this.onFeetValidator,
    this.onInchSaved,
    this.onInchValidator,
    this.onCentimeterSaved,
    this.onCentimeterValidator,
    this.onClickButton,
    this.heightFtController,
    this.heightInchController,
    this.heightInCmController,
  }) : super(key: key);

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
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  width: 2,
                ),
                Expanded(
                    flex: 7,
                    child: Text(isFeetInchInput ? 'title_measurement_in_feet_inch'.tr : 'title_measurement_centimeter'.tr,
                        style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w600))),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () => {
                      setState(() {
                        isFeetInchInput = !isFeetInchInput;
                      })
                    },
                    child: SvgPicture.asset(
                      width: 42,
                      "assets/images/measurement/icon_reverse.svg",
                    ),
                  ),
                ),
              ],
            ),
            Form(
                key: widget.formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Visibility(
                        visible: !isFeetInchInput,
                        child: const SizedBox(
                          height: 4,
                        )),
                    Visibility(
                      visible: !isFeetInchInput,
                      child: Text(
                        'label_input_height_cm'.tr,
                        style: CMEDTextUtils.inputTextLabelStyle,
                      ),
                    ),
                    Visibility(
                      visible: !isFeetInchInput,
                      child: CMEDTextField(
                        'hint_input_height_cm'.tr,
                        textEditingController: widget.heightInCmController,
                        onValidator: widget.onCentimeterValidator,
                        onSaved: widget.onCentimeterSaved,
                        keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
                      ),
                    ),
                    Visibility(
                      visible: isFeetInchInput,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 8,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(
                                width: 2,
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                    'label_input_height_feet'.tr,
                                    style: CMEDTextUtils.inputTextLabelStyle,
                                  )),
                              const SizedBox(
                                width: 4,
                              ),
                              Expanded(
                                  flex: 1,
                                  child: Text(
                                    'label_input_height_inch'.tr,
                                    style: CMEDTextUtils.inputTextLabelStyle,
                                  )),
                            ],
                          ),
                          const SizedBox(
                            height: 0,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 1,
                                child: CMEDTextField('input_label_hint_height_feet'.tr,
                                    textEditingController: widget.heightFtController,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                    onSaved: widget.onFeetSaved,
                                    onValidator: widget.onFeetValidator),
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Expanded(
                                flex: 1,
                                child: CMEDTextField('input_label_hint_height_inch'.tr,
                                    textEditingController: widget.heightInchController,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                                    onSaved: widget.onInchSaved,
                                    onValidator: widget.onInchValidator),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
            const SizedBox(
              height: 16.0,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_save'.tr,
                      () => {
                        if (widget.onClickButton != null)
                          {
                            if (isFeetInchInput){
                                if ((GetUtils.isNullOrBlank(widget.heightFtController?.value.text) ?? false) || (GetUtils.isNullOrBlank(widget.heightInchController?.value.text) ?? false)) {
                                  CMEDToastUtils.showErrorToast('message_input_data'.tr),}
                                else {
                                  widget.onClickButton!(((double.parse(widget.heightFtController?.value.text.trim()??"0.0") * 12.0) + double.parse(widget.heightInchController?.value.text.trim() ?? "0.0")) * 2.54,),
                                  Get.back()
                                }
                              } else {
                                if (GetUtils.isNullOrBlank(widget.heightInCmController?.value.text) ?? false){
                                    CMEDToastUtils.showErrorToast('message_input_data'.tr),}
                                else {
                                  widget.onClickButton!(double.parse(widget.heightInCmController?.value.text ?? '0.0')),
                                  Get.back()}
                              }
                          },
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 12.0,
                  ),
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_cancel'.tr,
                      () => {Get.back()},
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
