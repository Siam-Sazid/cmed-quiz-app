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
import '../../../../widget/cmed_radio_button.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';

class ChronicDiseasesInputDialogView extends BaseStatefulWidget {
  GlobalKey<FormState>? formKey;
  TextEditingController? textEditingController;
  Function? onClickButton;

  ChronicDiseasesInputDialogView({
    Key? key,
    this.formKey,
    this.textEditingController,
    this.onClickButton,
  }) : super(key: key);

  @override
  State<ChronicDiseasesInputDialogView> createState() => _ChronicDiseasesInputDialogViewState();
}

class _ChronicDiseasesInputDialogViewState extends State<ChronicDiseasesInputDialogView> {
  bool? isMedicineInput;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.whiteColor,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Form(
              key: widget.formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'Hypertensive*',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'Asthma',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'COPD',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'Kidney Disease',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'Heart Disease',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'Stroke',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'Cancer',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.textEditingController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isMedicineInput = data.value == 1 ?  true : false;
                          });
                          //controller.diabetic = data.value;
                        },
                        [
                          MasterDataDTO(labelEn: "Yes", value: 1),
                          MasterDataDTO(labelEn: "No", value: 0)
                        ],
                        isHorizontal: true ,
                        selectedItemPosition: 1,
                      ),
                    ],
                  ),
                  Visibility(
                    visible: isMedicineInput?? false,
                    child: CMEDTextField(
                      'Type Name',
                      textEditingController: widget.textEditingController,
                      //onValidator: onValidator,
                      //onSaved: onSaved,
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  ),





                ],
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                    child: CMEDWhiteElevatedButton(
                      'label_save'.tr, () => {
                        if (widget.onClickButton != null){
                            //Get.back()
                        },
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 16.0,
            ),
          ],
        ),
      ),
    );
  }
}
