import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/toast_utils.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import 'i_profile_controller.dart';

class MedicalProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  //allergies
  var hasAllergiesInFood = RxnBool();
  late TextEditingController allergiesInFoodNameController;

  var hasAllergiesInMedicine = RxnBool();
  late TextEditingController allergiesInMedicineNameController;

  bool? hasAllergiesInPollen;
  bool? hasAllergiesInDust;
  bool? hasAllergiesInMites;

  var hasAllergiesInOthers = RxnBool();
  late TextEditingController allergiesInOthersNameController;
  var allAllergies = RxList<String>();


  //current medication
  bool? isCurrentMedication;
  var showCurrentMedicationInput = false.obs;
  List<TextEditingController> currentMedicationMedicineNameControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseTypeControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseDateControllers = [];
  var currentMedicationMedicineNameFieldWidgetList = RxList<bool>();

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
  var previousInjuryFieldWidgetList = RxList<bool>();

  //surgeries
  bool? hasSurgeries;
  var showSurgeriesInput = false.obs;
  List<TextEditingController> surgeryDateControllers = [];
  List<TextEditingController> surgeryNameControllers = [];
  var surgeryFieldWidgetList = RxList<bool>();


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
    allAllergies.clear();
    PatientAllergicHistory? patientAllergicHistory = userProfile.value.patientAllergicHistory;
    hasAllergiesInFood.value = patientAllergicHistory?.food;
    allergiesInFoodNameController = TextEditingController(text: patientAllergicHistory?.foodTypeNames);
    if(hasAllergiesInFood.value??false) allAllergies.add('label_food'.tr);

    hasAllergiesInMedicine.value = patientAllergicHistory?.medicine;
    allergiesInMedicineNameController = TextEditingController(text: patientAllergicHistory?.medicineTypeNames);
    if(hasAllergiesInMedicine.value??false) allAllergies.add('label_medicine'.tr);

    hasAllergiesInPollen = patientAllergicHistory?.pollen;
    if(hasAllergiesInPollen??false) allAllergies.add('label_pollen'.tr);

    hasAllergiesInDust = patientAllergicHistory?.dust;
    if(hasAllergiesInDust??false) allAllergies.add('label_dust'.tr);

    hasAllergiesInMites = patientAllergicHistory?.mites;
    if(hasAllergiesInMites??false) allAllergies.add('label_mites'.tr);

    hasAllergiesInOthers.value = patientAllergicHistory?.other != null;
    allergiesInOthersNameController = TextEditingController(text: patientAllergicHistory?.other);
    if(hasAllergiesInOthers.value??false) allAllergies.add('label_others'.tr);
    if(allAllergies.isEmpty) allAllergies.add('no'.tr);






    //current medication
    currentMedicationMedicineNameControllers.clear();
    currentMedicationMedicineDoseTypeControllers.clear();
    currentMedicationMedicineDoseDateControllers.clear();
    currentMedicationMedicineNameFieldWidgetList.clear();

    currentMedicationMedicineNameControllers.add(TextEditingController());
    currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
    currentMedicationMedicineDoseDateControllers.add(TextEditingController());
    currentMedicationMedicineNameFieldWidgetList.add(true);

    //pregnancy
    pregnancyLMPDateController = TextEditingController();
    pregnancyEDDNameController = TextEditingController();

    //injuries
    previousInjuryDateControllers.clear();
    previousInjuryTypeControllers.clear();
    previousInjuryDescriptionControllers.clear();
    previousInjuryFieldWidgetList.clear();

    previousInjuryDateControllers.add(TextEditingController());
    previousInjuryTypeControllers.add(TextEditingController());
    previousInjuryDescriptionControllers.add(TextEditingController());
    previousInjuryFieldWidgetList.add(true);


    //surgery
    surgeryDateControllers.clear();
    surgeryNameControllers.clear();
    surgeryFieldWidgetList.clear();

    surgeryDateControllers.add(TextEditingController());
    surgeryNameControllers.add(TextEditingController());
    surgeryFieldWidgetList.add(true);

  }

  String? isRequiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'error_message_empty_field'.tr;
    }
    return null;
  }

  updateMedicalProfile() async {
    if (isLoading.isTrue) return;
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;
    formKey.currentState!.save();
    userProfile.value.patientAllergicHistory?.food = hasAllergiesInFood.value;
    userProfile.value.patientAllergicHistory?.foodTypeNames = hasAllergiesInFood.value == true ? allergiesInFoodNameController.text: null;
    userProfile.value.patientAllergicHistory?.medicine = hasAllergiesInMedicine.value;
    userProfile.value.patientAllergicHistory?.medicineTypeNames = hasAllergiesInMedicine.value == true ? allergiesInMedicineNameController.text: null;
    userProfile.value.patientAllergicHistory?.pollen = hasAllergiesInPollen;
    userProfile.value.patientAllergicHistory?.dust = hasAllergiesInDust;
    userProfile.value.patientAllergicHistory?.mites = hasAllergiesInMites;
    userProfile.value.patientAllergicHistory?.other = hasAllergiesInOthers.value == true ? allergiesInOthersNameController.text: null;
    updateCustomProfile();

  }

  addCurrentMedicationItemWidget() {
    currentMedicationMedicineNameControllers.add(TextEditingController());
    currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
    currentMedicationMedicineDoseDateControllers.add(TextEditingController());
    currentMedicationMedicineNameFieldWidgetList.add(true);
  }

  removeCurrentMedicationItemWidget(index) {
    currentMedicationMedicineNameFieldWidgetList.removeAt(index);
    currentMedicationMedicineNameControllers.removeAt(index);
    currentMedicationMedicineDoseTypeControllers.removeAt(index);
    currentMedicationMedicineNameFieldWidgetList.removeAt(index);
  }

  addPreviousInjuryItemWidget() {
    previousInjuryDateControllers.add(TextEditingController());
    previousInjuryTypeControllers.add(TextEditingController());
    previousInjuryDescriptionControllers.add(TextEditingController());
    previousInjuryFieldWidgetList.add(true);
  }

  removePreviousInjuryItemWidget(index) {
    previousInjuryFieldWidgetList.removeAt(index);
    previousInjuryDateControllers.removeAt(index);
    previousInjuryTypeControllers.removeAt(index);
    previousInjuryDescriptionControllers.removeAt(index);
  }

  addSurgeryItemWidget() {
    surgeryDateControllers.add(TextEditingController());
    surgeryNameControllers.add(TextEditingController());
    surgeryFieldWidgetList.add(true);
  }

  removeSurgeryItemWidget(index) {
    surgeryDateControllers.removeAt(index);
    surgeryNameControllers.removeAt(index);
    surgeryFieldWidgetList.removeAt(index);
  }


  updateCustomProfile() async{
      isLoading.value = true;
      repository?.updateProfile(AllUrl.getCustomProfileByUserIdUrl(userProfile.value.userId), userProfile.value).then((value) => {
        isLoading.value = false,
        if (value != null && value is UserProfile) {
          userProfile.value = value,
          _setUpdatedProfileToLocalStorage(value),
          {CMEDToastUtils.showSuccessToast('message_profile_update_successful'.tr)},
          Get.back(),
        }
        else {
          CMEDToastUtils.showErrorToast('message_profile_update_fail'.tr),
        }
      });
      initData();
  }

  _setUpdatedProfileToLocalStorage(UserProfile up) {
    LoggedUserDTO loggedUserDTO = LoggedUserDTO();
    loggedUserDTO.username = selectedUserDTO.value.username;
    loggedUserDTO.id = up.userId;
    loggedUserDTO.phone = up.phone;
    loggedUserDTO.firstName = up.firstName;
    loggedUserDTO.lastName = up.lastName;
    loggedUserDTO.loggedUserProfile = up;
    getStorage.write(PrefKey.keySelectedUserDTO, loggedUserDTO.toJson());
    getStorage.write(PrefKey.keySelectedUserProfileDTO, up.toJson());
  }
}
