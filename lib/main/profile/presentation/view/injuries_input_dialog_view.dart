import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../utils/toast_utils.dart';
import '../../../../widget/cmed_birth_date_picker.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';

class InjuriesInputDialogView extends BaseStatefulWidget {
  GlobalKey<FormState>? formKey;
  TextEditingController? textEditingController;
  Function? onClickButton;

  InjuriesInputDialogView({
    Key? key,
    this.formKey,
    this.textEditingController,
    this.onClickButton,
  }) : super(key: key);

  @override
  State<InjuriesInputDialogView> createState() => _InjuriesInputDialogViewState();
}

class _InjuriesInputDialogViewState extends State<InjuriesInputDialogView> {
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
                    'Previous Injury?',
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 8.0,
                        ),
                        Text(
                          'Injury Date',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: CMEDBirthDatePicker(
                            hint: CustomDateUtils.format(10102020),
                            onDateSelect: (DateTime date) {
                              //controller.birthDate = date;
                              //controller.ageController.text = "${AgeCalculator.age(date).years}";
                            },
                          ),
                        ),

                        Text(
                          'Injury Type',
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

                        const SizedBox(
                          height: 8.0,
                        ),
                        Text(
                          'Description',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        CMEDTextField(
                          'Type Description',
                          textEditingController: widget.textEditingController,
                          //onValidator: onValidator,
                          //onSaved: onSaved,
                          //keyboardType: keyboardType,
                          //inputFormatters: inputFormatters,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),

                ],
              ),
            ),

            const SizedBox(
              height: 8.0,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 0.0),
                    child: CMEDWhiteElevatedButton(
                      'Add More', () => {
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
              height: 8.0,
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
