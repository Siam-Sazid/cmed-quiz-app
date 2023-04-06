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
                                if(!controller.isLoading.value){
                                  controller.initData(),
                                  CMEDInputDialogs.showAllergiesInputDialog(),
                                }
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
                                    child: Obx(()=>Wrap(
                                      children: [Text(
                                        controller.allAllergies.join(', '),
                                        style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                      )],
                                    )),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),


                            InkWell(
                              onTap: () => {
                                if(!controller.isLoading.value){
                                  controller.initData(),
                                  CMEDInputDialogs.showCurrentMedicationInputDialog(),
                                }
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
                                    child: Obx(
                                      ()=> Container(
                                        width: Get.width-70,
                                        child: Text(
                                          controller.allCurrentMedication.join('\n'),
                                          style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                        ),
                                      ),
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
                                if(!controller.isLoading.value){
                                  controller.initData(),
                                  CMEDInputDialogs.showChronicDiseasesInputDialog(),
                                }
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
                                    child: Obx(
                                          ()=> Text(
                                        controller.allChronicDiseases.join('\n'),
                                        style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(
                              height: 16,
                            ),



                            Visibility(
                                visible: false,
                                child: InkWell(
                                  onTap: () => {
                                    if(!controller.isLoading.value){
                                      controller.initData(),
                                      CMEDInputDialogs.showPregnancyInputDialog(),
                                    }
                                  },
                                  child: Obx(()=>Column(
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
                                          controller.hasPregnancy.value == true ? 'yes'.tr : 'no'.tr,
                                          style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                        ),
                                      ),
                                      Visibility(
                                          visible: controller.hasPregnancy.value == true,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                            child: Text(
                                              '${'label_lmp'.tr}: ${controller.allPregnancy[0]}',
                                              style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                            ),
                                          ),
                                      ),
                                      Visibility(
                                        visible: controller.hasPregnancy.value == true,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                          child: Text(
                                            '${'label_edd'.tr}: ${controller.allPregnancy[1]}',
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        )
                                      )
                                    ],
                                  ))
                                ),
                              ),


                            const SizedBox(
                              height: 16,
                            ),


                            InkWell(
                              onTap: () => {
                                if(!controller.isLoading.value){
                                  controller.initData(),
                                  CMEDInputDialogs.showInjuriesInputDialog(),
                                }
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
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Obx(()=> Visibility(
                                          visible: controller.allInjuries.isEmpty,
                                          child: Text(
                                              controller.allInjuries.isEmpty ? 'no'.tr : 'yes'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                          ),
                                        )),
                                        Obx(
                                          ()=> Container(
                                            width: Get.width-70,
                                            child: Text(
                                            controller.allInjuries.join('\n'),
                                            style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                            ),
                                          ),
                                        )
                                      ],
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
                                if(!controller.isLoading.value){
                                  controller.initData(),
                                  CMEDInputDialogs.showSurgeriesInputDialog(),
                                }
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
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Obx(()=> Visibility(
                                          visible: controller.allSurgeries.isEmpty,
                                          child: Text(
                                              controller.allSurgeries.isEmpty ? 'no'.tr : 'yes'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                            )
                                          ),
                                        ),
                                        Obx(()=> Container(
                                          width: Get.width-70,
                                          child: Text(
                                              controller.allSurgeries.join('\n'),
                                              style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                            ),
                                        ),
                                        )
                                      ],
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

              Obx(() => Visibility(visible: controller.isLoading.value,
                  child: const Center(child: CircularProgressIndicator())
              )),

            ],
          ),
        ),
      ),
    );
  }
}
