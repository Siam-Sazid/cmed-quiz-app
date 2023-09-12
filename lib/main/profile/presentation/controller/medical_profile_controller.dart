import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/personal_profile_controller.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../api/all_url.dart';
import '../../../../enum/comorbidity_enum.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/toast_utils.dart';
import '../../../../utils/utils.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';
import '../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../useractivity/domain/dto/user_activity.dart';
import 'i_profile_controller.dart';
import 'dart:async';
import 'dart:convert';

class MedicalProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int? loggedUuserId;
  var userProfile = UserProfile().obs;
  var userProfileCopy = UserProfile();

  var genderId = 0.obs;
  //allergies
  var hasAllergiesInFood = false.obs;
  TextEditingController allergiesInFoodNameController= TextEditingController();

  var hasAllergiesInMedicine = false.obs;
  TextEditingController allergiesInMedicineNameController= TextEditingController();

  bool hasAllergiesInPollen = false;
  bool hasAllergiesInDust = false;
  bool hasAllergiesInMites = false;

  var hasAllergiesInOthers = false.obs;
  TextEditingController allergiesInOthersNameController= TextEditingController();
  var allAllergies = RxList<String>();


  //current medication
  var isCurrentMedication = false.obs;
  List<TextEditingController> currentMedicationMedicineNameControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseTypeControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseDateControllers = [];
  var currentMedicationMedicineNameFieldWidgetList = RxList<bool>();
  var allCurrentMedication = RxList<String>();

  //Chronic Diseases
  var hasChronicDiabatic = false.obs;
  TextEditingController chronicDiabaticDurationDateController = TextEditingController();

  var hasChronicHypertensive = false.obs;
  TextEditingController chronicHypertensiveDurationDateController = TextEditingController();

  var hasChronicAsthma = false.obs;
  TextEditingController chronicAsthmaDurationDateController = TextEditingController();


  var hasChronicCOPD = false.obs;
  TextEditingController chronicCOPDDurationDateController = TextEditingController();

  var hasChronicKidneyDisease = false.obs;
  TextEditingController chronicKidneyDiseaseDurationDateController = TextEditingController();


  var hasChronicHeartDisease = false.obs;
  TextEditingController chronicHeartDiseaseDurationDateController = TextEditingController();

  var hasChronicStroke = false.obs;
  TextEditingController chronicStrokeDurationDateController = TextEditingController();


  var hasChronicCancer = false.obs;
  TextEditingController chronicCancerDurationDateController = TextEditingController();

  var hasChronicDisability = false.obs;
  TextEditingController chronicDisabilityDurationDateController = TextEditingController();

  List<String> allDisabilities = [];
  var allChronicDiseases = RxList<String>();

  //pregnancy
  var hasPregnancy = false.obs;
  TextEditingController pregnancyLMPDateController = TextEditingController();
  TextEditingController pregnancyEDDDateController = TextEditingController();
  var allPregnancy = RxList<String>();

  //injuries
  var hasPreviousInjuries = false.obs;
  List<TextEditingController> previousInjuryDateControllers = [];
  List<TextEditingController> previousInjuryTypeControllers = [];
  List<TextEditingController> previousInjuryDescriptionControllers = [];
  var previousInjuryFieldWidgetList = RxList<bool>();
  var allInjuries = RxList<String>();

  //surgeries
  var hasSurgeries = false.obs;
  List<TextEditingController> surgeryDateControllers = [];
  List<TextEditingController> surgeryNameControllers = [];
  var surgeryFieldWidgetList = RxList<bool>();
  var allSurgeries = RxList<String>();


  MedicalProfileController({repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    loggedUuserId = selectedUserDTO.value.loggedUserProfile?.userId;
    getCustomProfileDataFromRemote();
  }

  void getCustomProfileDataFromRemote() {
    isLoading.value = true;
    repository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(loggedUuserId)).then((value) {
      if(value != null){
        _setUpdatedProfileToLocalStorage(value);
        userProfile.value = value;
        genderId.value = userProfile.value.gender??0;
        initData();
        isLoading.value = false;
      } else {
        isLoading.value = true;
        CMEDToastUtils.showErrorToast('message_no_internet'.tr);
      }
    });
  }

  void getCustomProfileDataFromLocal() async{
    if(!isLoading.value) {
      userProfile.value = UserProfile.fromJson(getStorage.read(PrefKey.keySelectedUserProfileDTO));
      initData();
    }
  }

  @override
  void onClose() {
    super.onClose();
    allergiesInMedicineNameController.dispose();
    allergiesInOthersNameController.dispose();

    chronicDiabaticDurationDateController.dispose();
    chronicHypertensiveDurationDateController.dispose();
    chronicAsthmaDurationDateController.dispose();
    chronicCOPDDurationDateController.dispose();
    chronicKidneyDiseaseDurationDateController.dispose();
    chronicHeartDiseaseDurationDateController.dispose();
    chronicStrokeDurationDateController.dispose();
    chronicCancerDurationDateController.dispose();

    pregnancyLMPDateController.dispose();
    pregnancyEDDDateController.dispose();
  }

  initData() {
    userProfileCopy = userProfile.value;
    //allergies
    allAllergies.clear();
    PatientAllergicHistory? patientAllergicHistory = userProfileCopy.patientAllergicHistory;
    hasAllergiesInFood.value = patientAllergicHistory?.food??false;
    if(hasAllergiesInFood.value){
      allergiesInFoodNameController = TextEditingController(text: patientAllergicHistory?.foodTypeNames);
      allAllergies.add('label_food'.tr);
    } else {
      allergiesInFoodNameController = TextEditingController();
    }

    hasAllergiesInMedicine.value = patientAllergicHistory?.medicine??false;
    if(hasAllergiesInMedicine.value) {
      allergiesInMedicineNameController = TextEditingController(text: patientAllergicHistory?.medicineTypeNames);
      allAllergies.add('label_medicine'.tr);
    } else {
      allergiesInMedicineNameController = TextEditingController();
    }

    hasAllergiesInPollen = patientAllergicHistory?.pollen??false;
    if(hasAllergiesInPollen) allAllergies.add('label_pollen'.tr);

    hasAllergiesInDust = patientAllergicHistory?.dust??false;
    if(hasAllergiesInDust) allAllergies.add('label_dust'.tr);

    hasAllergiesInMites = patientAllergicHistory?.mites??false;
    if(hasAllergiesInMites) allAllergies.add('label_mites'.tr);

    hasAllergiesInOthers.value = patientAllergicHistory?.other != null ? true : false;
    if(hasAllergiesInOthers.value) {
      allergiesInOthersNameController = TextEditingController(text: patientAllergicHistory?.other);
      allAllergies.add('label_others'.tr);
    } else {
      allergiesInOthersNameController = TextEditingController();
    }

    if(patientAllergicHistory == null) {
      allAllergies.add('N/A');
    } else if(allAllergies.isEmpty) {
      allAllergies.add('no'.tr);
    }


    //chronic diseases
    allChronicDiseases.clear();
    List<ComorbidityList>? comorbidityList = userProfileCopy.comorbidityList;
    List<DisabilitiesDTO>? disabilities = userProfileCopy.disabilities;


    try {
      var comorbidiyDM = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.DM.value).first;
      if(comorbidiyDM != null) {
        hasChronicDiabatic.value = true;
        if(comorbidiyDM.existIn != null) {
          chronicDiabaticDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyDM.existIn));
          allChronicDiseases.add('${'label_diabetic'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyDM.existIn)}');
        } else {
          allChronicDiseases.add('${'label_diabetic'.tr}; N/A');
        }
      }
    } catch(e) {}


    try {
      var comorbidiyHTN = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.HTN.value).first;
      if(comorbidiyHTN != null) {
        hasChronicHypertensive.value = true;
        if(comorbidiyHTN.existIn != null) {
          chronicHypertensiveDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyHTN.existIn));
          allChronicDiseases.add('${'label_hypertensive'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyHTN.existIn)}');
        } else {
          allChronicDiseases.add('${'label_hypertensive'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyAsthma = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.ASTHMA.value).first;
      if(comorbidiyAsthma != null) {
        hasChronicAsthma.value = true;
        if(comorbidiyAsthma.existIn != null) {
          chronicAsthmaDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyAsthma.existIn));
          allChronicDiseases.add('${'label_asthma'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyAsthma.existIn)}');
        } else {
          allChronicDiseases.add('${'label_asthma'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyCOPD = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.COPD.value).first;
      if(comorbidiyCOPD != null) {
        hasChronicCOPD.value = true;
        if(comorbidiyCOPD.existIn != null) {
          chronicCOPDDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyCOPD.existIn));
          allChronicDiseases.add('${'label_copd'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyCOPD.existIn)}');
        } else {
          allChronicDiseases.add('${'label_copd'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyKidneyDisease = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.CKD.value).first;
      if(comorbidiyKidneyDisease != null) {
        hasChronicKidneyDisease.value = true;
        if(comorbidiyKidneyDisease.existIn != null) {
          chronicKidneyDiseaseDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyKidneyDisease.existIn));
          allChronicDiseases.add('${'label_chronic_kidney_disease'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyKidneyDisease.existIn)}');
        } else {
          allChronicDiseases.add('${'label_chronic_kidney_disease'.tr}; N/A');
        }
      }
    } catch(e) {}


    try {
      var comorbidiyHeartDisease = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.CVD.value).first;
      if(comorbidiyHeartDisease != null) {
        hasChronicHeartDisease.value = true;
        if(comorbidiyHeartDisease.existIn != null) {
          chronicHeartDiseaseDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyHeartDisease.existIn));
          allChronicDiseases.add('${'label_heart_disease'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyHeartDisease.existIn)}');
        } else {
          allChronicDiseases.add('${'label_heart_disease'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyStroke = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.STROKE.value).first;
      if(comorbidiyStroke != null) {
        hasChronicStroke.value = true;
        if(comorbidiyStroke.existIn != null) {
          chronicStrokeDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyStroke.existIn));
          allChronicDiseases.add('${'label_stroke'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyStroke.existIn)}');
        } else {
          allChronicDiseases.add('${'label_stroke'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyCancer = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.CANCER.value).first;
      if(comorbidiyCancer != null) {
        hasChronicCancer.value = true;
        if(comorbidiyCancer.existIn != null) {
          chronicCancerDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyCancer.existIn));
          allChronicDiseases.add('${'label_cancer'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyCancer.existIn)}');
        } else {
          allChronicDiseases.add('${'label_cancer'.tr}; N/A');
        }
      }
    } catch(e) {}


    try {
      var comorbidiyDisability = comorbidityList?.where((element) => element.comorbidity?.id == ComorbidityEnum.DISABILITY.value).first;
      if(comorbidiyDisability != null) {
        hasChronicDisability.value = true;
        if(comorbidiyDisability.existIn != null) {
          chronicDisabilityDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyDisability.existIn));
          allChronicDiseases.add('${'label_disability'.tr}; ${CustomDateUtils.getYearOrMonthOrDayFromLong(comorbidiyDisability.existIn)}');
        } else {
          allChronicDiseases.add('${'label_disability'.tr}; N/A');
        }
      }
    } catch(e) {}

    if(comorbidityList == null) {
      allChronicDiseases.add('N/A');
    } else if(allChronicDiseases.isEmpty) {
      allChronicDiseases.add('no'.tr);
    }


    disabilities?.forEach((element) {
      allDisabilities.add(element.name!);
    });
    if(allChronicDiseases.isEmpty) allChronicDiseases.add('no'.tr);

    //current medication
    allCurrentMedication.clear();
    currentMedicationMedicineNameControllers.clear();
    currentMedicationMedicineDoseTypeControllers.clear();
    currentMedicationMedicineDoseDateControllers.clear();
    currentMedicationMedicineNameFieldWidgetList.clear();

    List<DrugHistory>? drugHistoryList = userProfileCopy.drugHistoryList;
    if(drugHistoryList == null || drugHistoryList.isEmpty) {
      currentMedicationMedicineNameControllers.add(TextEditingController());
      currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
      currentMedicationMedicineDoseDateControllers.add(TextEditingController());
      currentMedicationMedicineNameFieldWidgetList.add(true);
    } else {
      isCurrentMedication.value = true;
      for (var element in drugHistoryList) {
        currentMedicationMedicineNameControllers.add(TextEditingController(text: element.medicineName));
        currentMedicationMedicineDoseTypeControllers.add(TextEditingController(text: element.dosage));
        currentMedicationMedicineNameFieldWidgetList.add(true);
        if(element.durationTime != null) {
          currentMedicationMedicineDoseDateControllers.add(TextEditingController(text: CustomDateUtils.format(DateTime.now().subtract(Duration(days: element.durationTime??0)).millisecondsSinceEpoch)));
          allCurrentMedication.add('${element.medicineName}; ${element.dosage??"_"}; ${CustomDateUtils.getYearOrMonthOrDayFromDateTime(CustomDateUtils.getDateTimeSubtractedFromTimeByUnit(unit: element.durationUnit, time: element.durationTime??0))}');
        } else {
          currentMedicationMedicineDoseDateControllers.add(TextEditingController());
          allCurrentMedication.add('${element.medicineName}; ${element.dosage??"_"}');
        }

      }
    }

    if(drugHistoryList == null) {
      allCurrentMedication.add('N/A');
    } else if(allCurrentMedication.isEmpty) {
      allCurrentMedication.add('no'.tr);
    }


    //pregnancy
    allPregnancy.clear();
    hasPregnancy.value = userProfileCopy.pregnant??false;
    if(hasPregnancy.value) {
      pregnancyLMPDateController = TextEditingController(text: CustomDateUtils.format(userProfileCopy.lmpDate));
      pregnancyEDDDateController = TextEditingController(text: CustomDateUtils.format(userProfileCopy.eddDate));
    } else {
      pregnancyLMPDateController = TextEditingController();
      pregnancyEDDDateController = TextEditingController();
    }
    allPregnancy.add(pregnancyLMPDateController.text);
    allPregnancy.add(pregnancyEDDDateController.text);

    //injuries
    allInjuries.clear();
    previousInjuryDateControllers.clear();
    previousInjuryTypeControllers.clear();
    previousInjuryDescriptionControllers.clear();
    previousInjuryFieldWidgetList.clear();

    List<Injury>? injuries = userProfileCopy.injuries;
    if(injuries == null || injuries.isEmpty) {
      previousInjuryDateControllers.add(TextEditingController());
      previousInjuryTypeControllers.add(TextEditingController());
      previousInjuryDescriptionControllers.add(TextEditingController());
      previousInjuryFieldWidgetList.add(true);
    } else {
      hasPreviousInjuries.value = true;
      for (var element in injuries) {
        previousInjuryDateControllers.add(TextEditingController(text: CustomDateUtils.format(element.injuryDate)));
        previousInjuryTypeControllers.add(TextEditingController(text: element.injuryTypes));
        previousInjuryDescriptionControllers.add(TextEditingController(text: element.description));
        previousInjuryFieldWidgetList.add(true);
        allInjuries.add('${previousInjuryDateControllers.last.text}; ${previousInjuryTypeControllers.last.text}; ${previousInjuryDescriptionControllers.last.text}');
      }
    }

    if(injuries == null) {
      allInjuries.add('N/A');
    } else if(allInjuries.isEmpty) {
      allInjuries.add('no'.tr);
    }



    //surgery
    allSurgeries.clear();
    surgeryDateControllers.clear();
    surgeryNameControllers.clear();
    surgeryFieldWidgetList.clear();

    List<Surgery>? surgeries = userProfileCopy.surgeries;
    if(surgeries == null || surgeries.isEmpty) {
      surgeryDateControllers.add(TextEditingController());
      surgeryNameControllers.add(TextEditingController());
      surgeryFieldWidgetList.add(true);
    } else {
      hasSurgeries.value = true;
      for (var element in surgeries) {
        surgeryDateControllers.add(TextEditingController(text: CustomDateUtils.format(element.surgeryDate)));
        surgeryNameControllers.add(TextEditingController(text: element.surgeryName));
        surgeryFieldWidgetList.add(true);
        allSurgeries.add('${surgeryDateControllers.last.text}; ${surgeryNameControllers.last.text}');
      }
    }

    if(surgeries == null) {
      allSurgeries.add('N/A');
    } else if(allSurgeries.isEmpty) {
      allSurgeries.add('no'.tr);
    }

  }


  String? isRequiredValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'error_message_empty_field'.tr;
    }
    return null;
  }

  bool chronicDiseasesInputValidator() {
    allDisabilities = allDisabilities.toSet().toList();
    var errorMesage = '';
    if(hasChronicDiabatic.value == true && (chronicDiabaticDurationDateController.text.isEmpty || chronicDiabaticDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicHypertensive.value == true && (chronicHypertensiveDurationDateController.text.isEmpty || chronicHypertensiveDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicAsthma.value == true && (chronicAsthmaDurationDateController.text.isEmpty || chronicAsthmaDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicCOPD.value == true && (chronicHypertensiveDurationDateController.text.isEmpty || chronicCOPDDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicKidneyDisease.value == true && (chronicKidneyDiseaseDurationDateController.text.isEmpty || chronicKidneyDiseaseDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicHeartDisease.value == true && (chronicHeartDiseaseDurationDateController.text.isEmpty || chronicHeartDiseaseDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicStroke.value == true && (chronicStrokeDurationDateController.text.isEmpty || chronicStrokeDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicCancer.value == true && (chronicCancerDurationDateController.text.isEmpty || chronicCancerDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicDisability.value == true && allDisabilities.isEmpty) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicDisability.value == true && (chronicDisabilityDurationDateController.text.isEmpty || chronicDisabilityDurationDateController.text == 'N/A')) {
      errorMesage = 'error_answer_all_required_question'.tr;
    } else if(hasChronicDisability.value == true && allDisabilities.isEmpty) {
      errorMesage = 'error_select_disability'.tr;
    }

    if(errorMesage.isEmpty) {
      return true;
    } else {
      CMEDToastUtils.showErrorToast(errorMesage);
      return false;
    }

  }

  bool currentMedicationInputValidator() {
    if(isCurrentMedication.value == true) {
      for (var element in currentMedicationMedicineNameControllers) {
        if(element.text.isEmpty) {
          CMEDToastUtils.showErrorToast('error_answer_all_required_question'.tr);
          return false;
        }
      }
    }
    return true;
  }

  bool allergyInputValidator() {
    if (isLoading.isTrue) return false;
    final isValid = formKey.currentState!.validate();
    if (isValid) return true;

    return false;
  }

  bool pregnantInputValidator() {
    if(hasPregnancy.value){
      if(pregnancyLMPDateController.text.isEmpty || pregnancyLMPDateController.text == 'N/A') {
        CMEDToastUtils.showErrorToast('error_answer_all_required_question'.tr);
        return false;
      } else  if(pregnancyEDDDateController.text.isEmpty || pregnancyEDDDateController.text == 'N/A') {
        CMEDToastUtils.showErrorToast('error_answer_all_required_question'.tr);
        return false;
      }
    }
    return true;
  }

  bool injuryInputValidator() {
    if(hasPreviousInjuries.value == true) {
      for (var element in previousInjuryDateControllers) {
        if(element.text.isEmpty) {
          CMEDToastUtils.showErrorToast('error_answer_all_required_question'.tr);
          return false;
        }
      }
      for (var element in previousInjuryTypeControllers) {
        if(element.text.isEmpty) {
          CMEDToastUtils.showErrorToast('required type'.tr);
          return false;
        }
      }
    }

    return true;
  }

  bool surgeryInputValidator() {
    if(hasSurgeries.value == true) {
      for (var element in surgeryDateControllers) {
        if (element.text.isEmpty) {
          CMEDToastUtils.showErrorToast(
              'error_answer_all_required_question'.tr);
          return false;
        }
      }
    }
    return true;
  }

  updateAllergicProfile() async {
    if(allergyInputValidator()) {
      formKey.currentState!.save();
      var patientAllergicHistory = PatientAllergicHistory();
      patientAllergicHistory.food = hasAllergiesInFood.value;
      patientAllergicHistory.foodTypeNames = hasAllergiesInFood.value == true ? allergiesInFoodNameController.text: null;
      patientAllergicHistory.medicine = hasAllergiesInMedicine.value;
      patientAllergicHistory.medicineTypeNames = hasAllergiesInMedicine.value == true ? allergiesInMedicineNameController.text: null;
      patientAllergicHistory.pollen = hasAllergiesInPollen;
      patientAllergicHistory.dust = hasAllergiesInDust;
      patientAllergicHistory.mites = hasAllergiesInMites;
      patientAllergicHistory.other = hasAllergiesInOthers.value == true ? allergiesInOthersNameController.text: null;

      userProfileCopy.patientAllergicHistory = patientAllergicHistory;
      updateCustomProfile();
    }
  }

  updateChronicDiseasesProfile() async {
    if(chronicDiseasesInputValidator()) {
      formKey.currentState!.save();
      List<ComorbidityList>? comorbidityList = [];

      if(hasChronicDiabatic.value == true) {
        comorbidityList.add(
            ComorbidityList(
              existIn: DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicDiabaticDurationDateController.text).millisecondsSinceEpoch,
              comorbidity: Comorbidity(
                name: ComorbidityEnum.DM.name,
                id: ComorbidityEnum.DM.value,
              )
            )
        );
      }

      if(hasChronicHypertensive.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicHypertensiveDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.HTN.name,
                  id: ComorbidityEnum.HTN.value,
                )
            )
        );
      }

      if(hasChronicAsthma.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicAsthmaDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.ASTHMA.name,
                  id: ComorbidityEnum.ASTHMA.value,
                )
            )
        );
      }

      if(hasChronicCOPD.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicCOPDDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.COPD.name,
                  id: ComorbidityEnum.COPD.value,
                )
            )
        );
      }

      if(hasChronicKidneyDisease.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicKidneyDiseaseDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.CKD.name,
                  id: ComorbidityEnum.CKD.value,
                )
            )
        );
      }

      if(hasChronicHeartDisease.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicHeartDiseaseDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.CVD.name,
                  id: ComorbidityEnum.CVD.value,
                )
            )
        );
      }

      if(hasChronicStroke.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicStrokeDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.STROKE.name,
                  id: ComorbidityEnum.STROKE.value,
                )
            )
        );
      }

      if(hasChronicCancer.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicCancerDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.CANCER.name,
                  id: ComorbidityEnum.CANCER.value,
                )
            )
        );
      }

      if(hasChronicDisability.value == true) {
        comorbidityList.add(
            ComorbidityList(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicDisabilityDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.DISABILITY.name,
                  id: ComorbidityEnum.DISABILITY.value,
                )
            )
        );

        List<DisabilitiesDTO> selectedDisabilities = [];
        for (var element in allDisabilities) {
          selectedDisabilities.add(DisabilitiesDTO(name: element));
        }

        userProfileCopy.disabilities = selectedDisabilities;
      } else {
        userProfileCopy.disabilities = [];
      }


      userProfileCopy.comorbidityList = comorbidityList;

      updateCustomProfile();
    }
  }

  updatePregnantProfile() async {
    if(pregnantInputValidator()) {
      formKey.currentState!.save();
      userProfileCopy.pregnant = hasPregnancy.value;
      if(hasPregnancy.value) {
        userProfileCopy.lmpDate = DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(pregnancyLMPDateController.text).millisecondsSinceEpoch;
        userProfileCopy.eddDate = DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(pregnancyEDDDateController.text).millisecondsSinceEpoch;
      } else {
        userProfileCopy.lmpDate = null;
        userProfileCopy.eddDate = null;
      }
      updateCustomProfile();
    }
  }

  updateCurrentMedicationProfile() async {
    if(currentMedicationInputValidator()) {
      if(isCurrentMedication.value == null || isCurrentMedication.value == false) {
        userProfileCopy.drugHistoryList = [];
      } else {
        userProfileCopy.drugHistoryList = [];
        for (var i = 0; i < currentMedicationMedicineNameFieldWidgetList.length; i++) {
          var drugHistory;
          if(currentMedicationMedicineDoseDateControllers[i].text.isNotEmpty) {
            drugHistory = DrugHistory(medicineName: currentMedicationMedicineNameControllers[i].text, dosage: currentMedicationMedicineDoseTypeControllers[i].text, durationUnit: "DAY", durationTime: DateTime.now().difference(DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(currentMedicationMedicineDoseDateControllers[i].text)).inDays);
          } else {
            drugHistory = DrugHistory(medicineName: currentMedicationMedicineNameControllers[i].text, dosage: currentMedicationMedicineDoseTypeControllers[i].text);
          }
          userProfileCopy.drugHistoryList?.add(drugHistory);
        }
      }
      updateCustomProfile();
    }
  }

  updateInjuryProfile() async {
    if(injuryInputValidator()) {
      if(hasPreviousInjuries.value == null || hasPreviousInjuries.value == false) {
        userProfileCopy.injuries = [];
      } else {
        userProfileCopy.injuries = [];
        for (var i = 0; i < previousInjuryFieldWidgetList.length; i++) {
          var injury = Injury(previousInjury: true, injuryDate: DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(previousInjuryDateControllers[i].text).millisecondsSinceEpoch, injuryTypes: previousInjuryTypeControllers[i].text, description: previousInjuryDescriptionControllers[i].text );
          userProfileCopy.injuries?.add(injury);
        }
      }
      updateCustomProfile();
    }
  }

  updateSurgeryProfile() async {
    if(surgeryInputValidator()) {
      if(hasSurgeries.value == null || hasSurgeries.value == false) {
        userProfileCopy.surgeries = [];
      } else {
        userProfileCopy.surgeries = [];
        for (var i = 0; i < surgeryFieldWidgetList.length; i++) {
          var sugery = Surgery(previousSurgery: true, surgeryDate: DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(surgeryDateControllers[i].text).millisecondsSinceEpoch, surgeryName: surgeryNameControllers[i].text );
          userProfileCopy.surgeries?.add(sugery);
        }
      }
      updateCustomProfile();
    }
  }


  addCurrentMedicationItemWidget() {
    if(currentMedicationInputValidator()) {
      currentMedicationMedicineNameControllers.add(TextEditingController());
      currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
      currentMedicationMedicineDoseDateControllers.add(TextEditingController());
      currentMedicationMedicineNameFieldWidgetList.add(true);
    }
  }

  removeCurrentMedicationItemWidget(index) {
    currentMedicationMedicineNameFieldWidgetList.removeAt(index);
    currentMedicationMedicineDoseDateControllers.removeAt(index);
    currentMedicationMedicineNameControllers.removeAt(index);
    currentMedicationMedicineDoseTypeControllers.removeAt(index);
  }

  addPreviousInjuryItemWidget() {
    if(injuryInputValidator()) {
      previousInjuryDateControllers.add(TextEditingController());
      previousInjuryTypeControllers.add(TextEditingController());
      previousInjuryDescriptionControllers.add(TextEditingController());
      previousInjuryFieldWidgetList.add(true);
    }
  }

  removePreviousInjuryItemWidget(index) {
    previousInjuryFieldWidgetList.removeAt(index);
    previousInjuryDateControllers.removeAt(index);
    previousInjuryTypeControllers.removeAt(index);
    previousInjuryDescriptionControllers.removeAt(index);
  }

  addSurgeryItemWidget() {
    if(surgeryInputValidator()) {
      surgeryDateControllers.add(TextEditingController());
      surgeryNameControllers.add(TextEditingController());
      surgeryFieldWidgetList.add(true);
    }
  }

  removeSurgeryItemWidget(index) {
    surgeryFieldWidgetList.removeAt(index);
    surgeryDateControllers.removeAt(index);
    surgeryNameControllers.removeAt(index);
  }


  updateCustomProfile() async{
      isLoading.value = true;
      sendUserActivity();
      userProfileCopy.email =  userProfileCopy.email?.trim() == "" ? null : userProfileCopy.email; //error if empty
      repository?.updateProfile(AllUrl.getCustomProfileByUserIdUrl(userProfileCopy.userId), userProfileCopy).then((value) => {
        isLoading.value = false,
        if (value != null && value is UserProfile) {
          userProfileCopy = value,
          userProfile.value = value,
          _setUpdatedProfileToLocalStorage(value),
          {CMEDToastUtils.showSuccessToast('message_profile_update_successful'.tr)},
          Get.back(),
        }
        else {
          //CMEDToastUtils.showErrorToast('message_profile_update_fail'.tr),
        }
      });
      initData();
      Get.find<PersonalProfileController>().initData();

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

  sendUserActivity() {
    Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
      if (value != null) {
        Get.find<UserActivityRepository>().sendData(
            AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
            UserActivity(
                appUserId: loggedUserDTO?.id,
                memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
                companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
                isUsedApp: true,
                platform: Utils.getPlatformName()
            ).toJson()
        ),
      }
    });
  }
}
