import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../view/current_medication_input_dialog_view.dart';
import '../view/injuries_input_dialog_view.dart';
import '../view/surgeries_input_dialog_view.dart';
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

  //pregnancy
  bool? hasPregnancy;
  var showPregnancyInput = false.obs;
  late TextEditingController pregnancyLMPDateController;
  late TextEditingController pregnancyEDDNameController;

  //injuries
  bool? hasPreviousInjuries;
  var showPreviousInjuriesInput = false.obs;
  List<TextEditingController> previousInjuryDateControllers = [];
  List<TextEditingController> previousInjuryTypeControllers = [];
  List<TextEditingController> previousInjuryDescriptionControllers = [];
  var previousInjuryFieldWidgets = RxList<Widget>();
  
  //surgeries
  bool? hasSurgeries;
  var showSurgeriesInput = false.obs;
  List<TextEditingController> surgeryDateControllers = [];
  List<TextEditingController> surgeryNameControllers = [];
  var surgeryFieldWidgets = RxList<Widget>();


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

    pregnancyLMPDateController.dispose();
    pregnancyEDDNameController.dispose();

    for (var element in previousInjuryDateControllers) {element.dispose();}
    for (var element in previousInjuryTypeControllers) {element.dispose();}
    for (var element in previousInjuryDescriptionControllers) {element.dispose();}

    for (var element in surgeryDateControllers) {element.dispose();}
    for (var element in surgeryNameControllers) {element.dispose();}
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
    currentMedicationMedicineNameFieldWidgets.clear();

    currentMedicationMedicineNameControllers.add(TextEditingController());
    currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
    currentMedicationMedicineDoseDateControllers.add(TextEditingController());
    currentMedicationMedicineNameFieldWidgets.add(generateMedicineNameFieldWidget(currentMedicationMedicineNameControllers.last, currentMedicationMedicineDoseTypeControllers.last, currentMedicationMedicineDoseDateControllers.last, UniqueKey(), this));

    //pregnancy
    pregnancyLMPDateController = TextEditingController();
    pregnancyEDDNameController = TextEditingController();

    //injuries
    previousInjuryDateControllers.clear();
    previousInjuryTypeControllers.clear();
    previousInjuryDescriptionControllers.clear();
    previousInjuryFieldWidgets.clear();

    previousInjuryDateControllers.add(TextEditingController());
    previousInjuryTypeControllers.add(TextEditingController());
    previousInjuryDescriptionControllers.add(TextEditingController());
    previousInjuryFieldWidgets.add(generatePreviousInjuryFieldWidget(previousInjuryDateControllers.last, previousInjuryTypeControllers.last, previousInjuryDescriptionControllers.last, UniqueKey(), this));


    //surgery
    surgeryDateControllers.clear();
    surgeryNameControllers.clear();
    surgeryFieldWidgets.clear();

    surgeryDateControllers.add(TextEditingController());
    surgeryNameControllers.add(TextEditingController());
    surgeryFieldWidgets.add(generateSurgeryFieldWidget(surgeryDateControllers.last, surgeryNameControllers.last, UniqueKey(), this));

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
    currentMedicationMedicineNameFieldWidgets.removeAt(index);
  }


  addPreviousInjuryItemWidget() {
    previousInjuryDateControllers.add(TextEditingController());
    previousInjuryTypeControllers.add(TextEditingController());
    previousInjuryDescriptionControllers.add(TextEditingController());
    previousInjuryFieldWidgets.add(generatePreviousInjuryFieldWidget(previousInjuryDateControllers.last, previousInjuryTypeControllers.last, previousInjuryDescriptionControllers.last, UniqueKey(), this));
  }

  removePreviousInjuryItemWidget(uniqueKey) {
    int index = 0;
    for (var element in previousInjuryFieldWidgets) {
      if(element.key == uniqueKey) {
        break;
      }
      index++;
    }
    previousInjuryFieldWidgets.removeAt(index);
    previousInjuryDateControllers.removeAt(index);
    previousInjuryTypeControllers.removeAt(index);
    previousInjuryDescriptionControllers.removeAt(index);
  }

  addSurgeryItemWidget() {
    surgeryDateControllers.add(TextEditingController());
    surgeryNameControllers.add(TextEditingController());
    surgeryFieldWidgets.add(generateSurgeryFieldWidget(surgeryDateControllers.last, surgeryNameControllers.last, UniqueKey(), this));
  }

  removeSurgeryItemWidget(uniqueKey) {
    int index = 0;
    for (var element in surgeryFieldWidgets) {
      if(element.key == uniqueKey) {
        break;
      }
      index++;
    }
    surgeryDateControllers.removeAt(index);
    surgeryNameControllers.removeAt(index);
    surgeryFieldWidgets.removeAt(index);
  }
}
