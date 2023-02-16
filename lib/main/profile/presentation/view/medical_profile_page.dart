import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../controller/medical_profile_controller.dart';
class MedicalProfilePage extends GetView<MedicalProfileController>  {
  MedicalProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 4,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
                child: Card(
                  shadowColor: CMEDColor.primaryColor,
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            InkWell(
                              onTap: () => {
                                controller.initData(),
                                CMEDInputDialogs.showAllergiesInputDialog(),
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'label_allergies'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Wrap(
                                      children: [Obx(
                                        ()=> Text(
                                          controller.allAllergies.join(', '),
                                          style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                        ),
                                      )],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),


                            InkWell(
                              onTap: () => {
                                CMEDInputDialogs.showCurrentMedicationInputDialog(),
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'label_current_medications'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'Napa, 1+0+1, 15 Days',
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),


                            InkWell(
                              onTap: () => {
                                CMEDInputDialogs.showChronicDiseasesInputDialog(),
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'label_chronic_diseases'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      "Diabetic, 2 Years",
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      "Hypertensive, 3 Years",
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),


                            InkWell(
                              onTap: () => {
                                CMEDInputDialogs.showPregnancyInputDialog(),
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'label_pregnancy'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      "Yes",
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      "LMP - 27 Mar 2022",
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      "EDD - 2 Feb 2023",
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),


                            InkWell(
                              onTap: () => {
                                CMEDInputDialogs.showInjuriesInputDialog(),
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'label_injuries'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'No',
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),

                            InkWell(
                              onTap: () => {
                                CMEDInputDialogs.showSurgeriesInputDialog(),
                              },
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'label_surgeries'.tr,
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                    child: Text(
                                      'No',
                                      style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                    ),
                                  ),
                                ],
                              ),
                            ),


                            const SizedBox(
                              height: 16,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
