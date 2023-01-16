import 'package:cmed_user_app_flutter/main/profile/presentation/view/height_input_dialog_view.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../main/profile/presentation/view/allergies_input_dialog_view.dart';
import '../../main/profile/presentation/view/chronic_disaeases_input_dialog_view.dart';
import '../../main/profile/presentation/view/current_medication_input_dialog_view.dart';
import '../../main/profile/presentation/view/injuries_input_dialog_view.dart';
import '../../main/profile/presentation/view/past_medications_input_dialog_view.dart';
import '../../main/profile/presentation/view/pregnancy_input_dialog_view.dart';
import '../../main/profile/presentation/view/surgeries_input_dialog_view.dart';
import '../../utils/color_util.dart';

import '../../utils/text_utils.dart';

class CMEDInputDialogs {
  static void showSingleInputDialog(
      String titleText, {
        Function? onClickButton,
        String? inputLabelText,
        TextEditingController? textEditingController,
        Function? onSaved,
        Function? onValidator,
        GlobalKey<FormState>? formKey,
        TextInputType? keyboardType,
        List<TextInputFormatter>? inputFormatters,
      }) {
    Get.defaultDialog(
        radius: 0,
        backgroundColor: Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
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
                Visibility(
                    visible: inputLabelText != null,
                    child: Text(
                      inputLabelText ?? '',
                      style: CMEDTextUtils.inputTextLabelStyle,
                    )),
                Form(
                    key: formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: CMEDTextField(
                      inputLabelText ?? '',
                      textEditingController: textEditingController,
                      onValidator: onValidator,
                      onSaved: onSaved,
                      keyboardType: keyboardType,
                      inputFormatters: inputFormatters,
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

                            if (onClickButton != null)
                              {
                                onClickButton(),
                              },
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
                              () => {Get.back()},
                          buttonTextColor: CMEDColor.colorRed,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 12.0,
                ),
              ],
            ),
          ),
        ));
  }

  static void showHeightInputDialog({
    GlobalKey<FormState>? formKey,
    Function? onFeetSaved,
    Function? onFeetValidator,
    Function? onInchSaved,
    Function? onInchValidator,
    Function? onCentimeterSaved,
    Function? onCentimeterValidator,
    Function? onClickButton,
    TextEditingController? heightInCmController,
    TextEditingController? heightFtController,
    TextEditingController? heightInchController,
  }) {
    Get.defaultDialog(
      radius: 0,
      backgroundColor: Colors.grey.shade100,
      title: 'label_edit_height'.tr,
      titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
      content: HeightInputDialogView(
        formKey: formKey,
        onFeetSaved: onFeetSaved,
        onFeetValidator: onFeetValidator,
        heightFtController:heightFtController,
        onInchSaved: onInchSaved,
        onInchValidator: onInchValidator,
        heightInchController:heightInchController,
        onCentimeterSaved: onCentimeterSaved,
        onCentimeterValidator: onCentimeterValidator,
        heightInCmController: heightInCmController,
        onClickButton: onClickButton,
      ),
    );
  }


  static void showAllergiesInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? textEditingController,
    Function? onClickButton,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('label_allergies'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                    IconButton(icon: const Icon(Icons.close,), onPressed: () {
                      Get.back();
                    },)
                  ],
                ),
                Flexible(
                  child: AllergiesInputDialogView(
                    formKey: formKey,
                    textEditingController: textEditingController,
                    onClickButton: onClickButton,
                  ),
                ),
              ]
          ),
        );
      },
    );
  }


  static void showCurrentMedicationInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? currentMedicationController,
    Function? onClickButton,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('label_current_medications'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                    IconButton(icon: const Icon(Icons.close,), onPressed: () {
                      Get.back();
                    },)
                  ],
                ),
                Flexible(
                  child: CurrentMedicationInputDialogView(
                    formKey: formKey,
                    currentMedicationController: currentMedicationController,
                    onClickButton: onClickButton,
                  ),
                ),
              ]
          ),
        );
      },
    );
  }

  static void showChronicDiseasesInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? textEditingController,
    Function? onClickButton,
  }) {

    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('label_chronic_diseases'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                    IconButton(icon: const Icon(Icons.close,), onPressed: () {
                      Get.back();
                    },)
                  ],
                ),
                Flexible(
                  child: ChronicDiseasesInputDialogView(
                    formKey: formKey,
                    textEditingController: textEditingController,
                    onClickButton: onClickButton,
                  ),
                ),
              ]
          ),
        );
      },
    );
  }

  static void showPastMedicationsInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? textEditingController,
    Function? onClickButton,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('label_past_medications'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                    IconButton(icon: const Icon(Icons.close,), onPressed: () {
                      Get.back();
                    },)
                  ],
                ),
                Flexible(
                  child: PastMedicationsInputDialogView(
                    formKey: formKey,
                    textEditingController: textEditingController,
                    onClickButton: onClickButton,
                  ),
                ),
              ]
          ),
        );
      },
    );
  }

  static void showPregnancyInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? textEditingController,
    Function? onClickButton,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('label_pregnancy'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                    IconButton(icon: const Icon(Icons.close,), onPressed: () {
                      Get.back();
                    },)
                  ],
                ),
                Flexible(
                  child: PregnancyInputDialogView(
                    formKey: formKey,
                    textEditingController: textEditingController,
                    onClickButton: onClickButton,
                  ),
                ),
              ]
          ),
        );
      },
    );
  }


  static void showInjuriesInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? textEditingController,
    Function? onClickButton,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Container(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            width: double.maxFinite,
            color: Colors.grey.shade100,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text('label_injuries'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                      ),
                      IconButton(icon: const Icon(Icons.close,), onPressed: () {
                        Get.back();
                      },)
                    ],
                  ),
                  Flexible(
                    child: InjuriesInputDialogView(
                      formKey: formKey,
                      textEditingController: textEditingController,
                      onClickButton: onClickButton,
                    ),
                  ),
                ]
            ),
          ),
        );
      },
    );
  }


  static void showSurgeriesInputDialog({
    GlobalKey<FormState>? formKey,
    TextEditingController? textEditingController,
    Function? onClickButton,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.all(8.0),
          content: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('label_surgeries'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                    ),
                    IconButton(icon: const Icon(Icons.close,), onPressed: () {
                      Get.back();
                    },)
                  ],
                ),
                Flexible(
                  child: SurgeriesInputDialogView(
                    formKey: formKey,
                    textEditingController: textEditingController,
                    onClickButton: onClickButton,
                  ),
                ),
              ]
          ),
        );
      },
    );
  }

}
