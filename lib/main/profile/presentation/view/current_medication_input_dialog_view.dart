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

class CurrentMedicationInputDialogView extends BaseStatefulWidget {
  GlobalKey<FormState>? formKey;
  TextEditingController? currentMedicationController;
  Function? onClickButton;

  CurrentMedicationInputDialogView({
    Key? key,
    this.formKey,
    this.currentMedicationController,
    this.onClickButton,
  }) : super(key: key);

  @override
  State<CurrentMedicationInputDialogView> createState() => _CurrentMedicationInputDialogViewState();
}

class _CurrentMedicationInputDialogViewState extends State<CurrentMedicationInputDialogView> {
  bool? isCurrentMedicationInput;

  List<TextEditingController> medicineNameControllers = [];
  List<TextEditingController> medicineDoseTypeControllers = [];
  List<TextEditingController> medicineDoseDateControllers = [];
  List<Widget> medicineNameFieldWidgets = [];

  @override
  initState() {
    super.initState();
    medicineNameControllers.add(TextEditingController(text: 'hello'));
    medicineDoseTypeControllers.add(TextEditingController());
    medicineDoseDateControllers.add(TextEditingController());
    medicineNameFieldWidgets.add(generateMedicineNameFieldWidget(medicineNameControllers.last, medicineDoseTypeControllers.last, medicineDoseDateControllers.last, UniqueKey()));

    medicineNameControllers.add(TextEditingController());
    medicineDoseTypeControllers.add(TextEditingController());
    medicineDoseDateControllers.add(TextEditingController());
    medicineNameFieldWidgets.add(generateMedicineNameFieldWidget(medicineNameControllers.last, medicineDoseTypeControllers.last, medicineDoseDateControllers.last, UniqueKey()));

  }

  @override
  void dispose() {
    super.dispose();
    for (var element in medicineNameControllers) {element.dispose();}
    for (var element in medicineDoseTypeControllers) {element.dispose();}
  }

  generateMedicineNameFieldWidget(TextEditingController medicineNameController, TextEditingController medicineDoseTypeController, TextEditingController medicineDoseDateController, Key uniqueKey) {
    return Column(
      key: uniqueKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 8.0,
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                'Medicine Name*',
                style: CMEDTextUtils.inputTextLabelStyle,
              ),
            ),
            Visibility(
              visible: medicineNameFieldWidgets.length > 0,
              child: IconButton(
                  icon: const Icon(Icons.delete, size: 20, color: Colors.red,),
                  onPressed: (){
                    int index = 0;
                    for (var element in medicineNameFieldWidgets) {
                      if(element.key == uniqueKey) {
                        break;
                      }
                      index++;
                    }
                    setState(() {
                      medicineNameFieldWidgets.removeAt(index);
                      medicineNameControllers.removeAt(index);
                      medicineDoseTypeControllers.removeAt(index);
                      medicineDoseDateControllers.removeAt(index);
                      if(medicineNameFieldWidgets.length == 0) {
                        isCurrentMedicationInput = false;
                      }
                    });
                  }
              ),
            )
          ],
        ),
        CMEDTextField(
          'Type Name',
          textEditingController: medicineNameController,
          //onValidator: onValidator,
          //onSaved: onSaved,
          //keyboardType: keyboardType,
          //inputFormatters: inputFormatters,
        ),


        const SizedBox(
          height: 8.0,
        ),
        Text(
          'Dose',
          style: CMEDTextUtils.inputTextLabelStyle,
        ),
        CMEDTextField(
          'Type Dose',
          textEditingController: medicineDoseTypeController,
          //onValidator: onValidator,
          //onSaved: onSaved,
          //keyboardType: keyboardType,
          //inputFormatters: inputFormatters,
        ),

        const SizedBox(
          height: 8.0,
        ),
        Text(
          'Using For',
          style: CMEDTextUtils.inputTextLabelStyle,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: CMEDBirthDatePicker(
            hint: CustomDateUtils.format(10102020),
            onDateSelect: (DateTime date) {
              //controller.birthDate = date;
              //controller.ageController.text = "${AgeCalculator.age(date).years}";
              medicineDoseDateController.text = date.toString();
            },
          ),
        ),
        const Divider(height: 1,color: CMEDColor.disableColor,),

      ],
    );
  }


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
                    'label_current_medications'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        textEditingController:
                        widget.currentMedicationController,
                            (data) {
                          debugPrint("data:$data");
                          setState(() {
                            isCurrentMedicationInput = data.value == 1 ?  true : false;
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
                    visible: isCurrentMedicationInput?? false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: medicineNameFieldWidgets,
                    ),
                  )

                ],
              ),
            ),


            const SizedBox(
              height: 8.0,
            ),
            Visibility(
              visible: isCurrentMedicationInput?? false,
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                      child: CMEDWhiteElevatedButton(
                        'Add More', () => {
                          setState(() {
                            for (var element in medicineNameControllers) {print(element.text);}
                            medicineNameControllers.add(TextEditingController());
                            medicineDoseTypeControllers.add(TextEditingController());
                            medicineDoseDateControllers.add(TextEditingController());
                            medicineNameFieldWidgets.add(generateMedicineNameFieldWidget(medicineNameControllers.last, medicineDoseTypeControllers.last, medicineDoseDateControllers.last, UniqueKey()));
                          }),
                        },
                      ),
                    ),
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
