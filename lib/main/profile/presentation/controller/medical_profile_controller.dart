import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view/current_medication_input_dialog_view.dart';
import 'i_profile_controller.dart';

class MedicalProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  //allergies
  bool? hasAllergiesInMedicine;
  var showAllergiesInMedicineNameInput = false.obs;
  late TextEditingController allergiesInMedicineNameController;

  bool? hasAllergiesInPollen;
  bool? hasAllergiesInDust;
  bool? hasAllergiesInMites;

  bool? hasAllergiesInOthers;
  var showAllergiesInOthersNameInput = false.obs;
  late TextEditingController allergiesInOthersNameController;

  //current medication
  bool? isCurrentMedication;
  var showCurrentMedicationInput = false.obs;
  List<TextEditingController> currentMedicationMedicineNameControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseTypeControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseDateControllers = [];
  var currentMedicationMedicineNameFieldWidgets = RxList<Widget>();

  //Chronic Diseases
  bool? hasChronicDiabatic;
  var showChronicDiabaticDurationInput = false.obs;
  late TextEditingController chronicDiabaticDurationDateController;

  bool? hasChronicHypertensive;
  var showChronicHypertensiveDurationInput = false.obs;
  late TextEditingController chronicHypertensiveDurationDateController;

  bool? hasChronicAsthma;
  var showChronicAsthmaDurationInput = false.obs;
  late TextEditingController chronicAsthmaDurationDateController;

  bool? hasChronicCOPD;
  var showChronicCOPDDurationInput = false.obs;
  late TextEditingController chronicCOPDDurationDateController;

  bool? hasChronicKidneyDisease;
  var showChronicKidneyDiseaseDurationInput = false.obs;
  late TextEditingController chronicKidneyDiseaseDurationDateController;

  bool? hasChronicHeartDisease;
  var showChronicHeartDiseaseDurationInput = false.obs;
  late TextEditingController chronicHeartDiseaseDurationDateController;

  bool? hasChronicStrke;
  var showChronicStrkeDurationInput = false.obs;
  late TextEditingController chronicStrkeDurationDateController;

  bool? hasChronicCancer;
  var showChronicCancerDurationInput = false.obs;
  late TextEditingController chronicCancerDurationDateController;

  bool? hasChronicDisability;
  var showChronicDisabilityDurationInput = false.obs;


  MedicalProfileController({repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  @override
  void onClose() {
    super.onClose();
    allergiesInMedicineNameController.dispose();
    allergiesInOthersNameController.dispose();
    for (var element in currentMedicationMedicineNameControllers) {element.dispose();}
    for (var element in currentMedicationMedicineDoseTypeControllers) {element.dispose();}
    for (var element in currentMedicationMedicineDoseDateControllers) {element.dispose();}
  }

  initData() {
    //allergies
    hasAllergiesInMedicine = true;
    showAllergiesInMedicineNameInput.value = true;
    allergiesInMedicineNameController = TextEditingController(text: 'Histacin');
    allergiesInOthersNameController = TextEditingController();
    hasAllergiesInPollen = null;

    //current medication
    currentMedicationMedicineNameControllers.clear();
    currentMedicationMedicineDoseTypeControllers.clear();
    currentMedicationMedicineDoseDateControllers.clear();

    currentMedicationMedicineNameControllers.add(TextEditingController(text: 'hello'));
    currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
    currentMedicationMedicineDoseDateControllers.add(TextEditingController());
    currentMedicationMedicineNameFieldWidgets.add(generateMedicineNameFieldWidget(currentMedicationMedicineNameControllers.last, currentMedicationMedicineDoseTypeControllers.last, currentMedicationMedicineDoseDateControllers.last, UniqueKey(), this));

    currentMedicationMedicineNameControllers.add(TextEditingController());
    currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
    currentMedicationMedicineDoseDateControllers.add(TextEditingController());
    currentMedicationMedicineNameFieldWidgets.add(generateMedicineNameFieldWidget(currentMedicationMedicineNameControllers.last, currentMedicationMedicineDoseTypeControllers.last, currentMedicationMedicineDoseDateControllers.last, UniqueKey(), this));
  }

  String? isRequiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'error_message_empty_field'.tr;
    }
    return null;
  }

  updateMedicalProfile() {
    if (isLoading.isTrue) return;
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;
    formKey.currentState!.save();

    print(allergiesInMedicineNameController.text);

  }

  addCurrentMedicationItemWidget() {
    currentMedicationMedicineNameControllers.add(TextEditingController());
    currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
    currentMedicationMedicineDoseDateControllers.add(TextEditingController());
    currentMedicationMedicineNameFieldWidgets.add(generateMedicineNameFieldWidget(currentMedicationMedicineNameControllers.last, currentMedicationMedicineDoseTypeControllers.last, currentMedicationMedicineDoseDateControllers.last, UniqueKey(), this));
  }

  removeCurrentMedicationItemWidget(uniqueKey) {
    int index = 0;
    for (var element in currentMedicationMedicineNameFieldWidgets) {
      if(element.key == uniqueKey) {
        break;
      }
      index++;
    }
    currentMedicationMedicineNameFieldWidgets.removeAt(index);
    currentMedicationMedicineNameControllers.removeAt(index);
    currentMedicationMedicineDoseTypeControllers.removeAt(index);
    currentMedicationMedicineDoseDateControllers.removeAt(index);
  }
}
