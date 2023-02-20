import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../../api/all_url.dart';
import '../../../../enum/comorbidity_enum.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/toast_utils.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import 'i_profile_controller.dart';

class MedicalProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  //allergies
  var hasAllergiesInFood = RxnBool();
  TextEditingController allergiesInFoodNameController= TextEditingController();

  var hasAllergiesInMedicine = RxnBool();
  TextEditingController allergiesInMedicineNameController= TextEditingController();

  bool? hasAllergiesInPollen;
  bool? hasAllergiesInDust;
  bool? hasAllergiesInMites;

  var hasAllergiesInOthers = RxnBool();
  TextEditingController allergiesInOthersNameController= TextEditingController();
  var allAllergies = RxList<String>();


  //current medication
  var isCurrentMedication = RxnBool();
  List<TextEditingController> currentMedicationMedicineNameControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseTypeControllers = [];
  List<TextEditingController> currentMedicationMedicineDoseDateControllers = [];
  var currentMedicationMedicineNameFieldWidgetList = RxList<bool>();
  var allCurrentMedication = RxList<String>();

  //Chronic Diseases
  var hasChronicDiabatic = RxnBool();
  TextEditingController chronicDiabaticDurationDateController = TextEditingController();

  var hasChronicHypertensive = RxnBool();
  TextEditingController chronicHypertensiveDurationDateController = TextEditingController();


  var hasChronicAsthma = RxnBool();
  TextEditingController chronicAsthmaDurationDateController = TextEditingController();


  var hasChronicCOPD = RxnBool();
  TextEditingController chronicCOPDDurationDateController = TextEditingController();

  var hasChronicKidneyDisease = RxnBool();
  TextEditingController chronicKidneyDiseaseDurationDateController = TextEditingController();


  var hasChronicHeartDisease = RxnBool();
  TextEditingController chronicHeartDiseaseDurationDateController = TextEditingController();

  var hasChronicStroke = RxnBool();
  TextEditingController chronicStrokeDurationDateController = TextEditingController();


  var hasChronicCancer = RxnBool();
  TextEditingController chronicCancerDurationDateController = TextEditingController();

  var hasChronicDisability = RxnBool();
  TextEditingController chronicDisabilityDurationDateController = TextEditingController();

  List<String> allDisabilities = [];
  var allChronicDiseases = RxList<String>();

  //pregnancy
  var hasPregnancy = RxnBool();
  TextEditingController pregnancyLMPDateController = TextEditingController();
  TextEditingController pregnancyEDDDateController= TextEditingController();

  //injuries
  var hasPreviousInjuries = RxnBool();
  List<TextEditingController> previousInjuryDateControllers = [];
  List<TextEditingController> previousInjuryTypeControllers = [];
  List<TextEditingController> previousInjuryDescriptionControllers = [];
  var previousInjuryFieldWidgetList = RxList<bool>();
  var allInjuries = RxList<String>();

  //surgeries
  var hasSurgeries = RxnBool();
  List<TextEditingController> surgeryDateControllers = [];
  List<TextEditingController> surgeryNameControllers = [];
  var surgeryFieldWidgetList = RxList<bool>();
  var allSurgeries = RxList<String>();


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


    //chronic diseases
    allChronicDiseases.clear();
    List<Comorbidities>? comorbidities = userProfile.value.comorbidities;
    List<DisabilitiesDTO>? disabilities = userProfile.value.disabilities;


    try {
      var comorbidiyDM = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.DM.value).first;
      if(comorbidiyDM != null) {
        hasChronicDiabatic.value = true;
        if(comorbidiyDM.existIn != null) {
          chronicDiabaticDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyDM.existIn));
          allChronicDiseases.add('${'label_diabetic'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyDM.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_diabetic'.tr}; N/A');
        }
      }
    } catch(e) {}


    try {
      var comorbidiyHTN = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.HTN.value).first;
      if(comorbidiyHTN != null) {
        hasChronicHypertensive.value = true;
        if(comorbidiyHTN.existIn != null) {
          chronicHypertensiveDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyHTN.existIn));
          allChronicDiseases.add('${'label_hypertensive'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyHTN.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_hypertensive'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyAsthma = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.ASTHMA.value).first;
      if(comorbidiyAsthma != null) {
        hasChronicAsthma.value = true;
        if(comorbidiyAsthma.existIn != null) {
          chronicAsthmaDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyAsthma.existIn));
          allChronicDiseases.add('${'label_asthma'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyAsthma.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_asthma'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyCOPD = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.COPD.value).first;
      if(comorbidiyCOPD != null) {
        hasChronicCOPD.value = true;
        if(comorbidiyCOPD.existIn != null) {
          chronicCOPDDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyCOPD.existIn));
          allChronicDiseases.add('${'label_copd'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyCOPD.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_copd'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyKidneyDisease = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.CKD.value).first;
      if(comorbidiyKidneyDisease != null) {
        hasChronicKidneyDisease.value = true;
        if(comorbidiyKidneyDisease.existIn != null) {
          chronicKidneyDiseaseDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyKidneyDisease.existIn));
          allChronicDiseases.add('${'label_kidney_disease'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyKidneyDisease.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_kidney_disease'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyHeartDisease = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.CVD.value).first;
      if(comorbidiyHeartDisease != null) {
        hasChronicHeartDisease.value = true;
        if(comorbidiyHeartDisease.existIn != null) {
          chronicHeartDiseaseDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyHeartDisease.existIn));
          allChronicDiseases.add('${'label_kidney_disease'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyHeartDisease.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_kidney_disease'.tr}; N/A');
        }
      }
    } catch(e) {}


    try {
      var comorbidiyHeartDisease = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.CVD.value).first;
      if(comorbidiyHeartDisease != null) {
        hasChronicHeartDisease.value = true;
        if(comorbidiyHeartDisease.existIn != null) {
          chronicHeartDiseaseDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyHeartDisease.existIn));
          allChronicDiseases.add('${'label_heart_disease'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyHeartDisease.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_heart_disease'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyStroke = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.STROKE.value).first;
      if(comorbidiyStroke != null) {
        hasChronicStroke.value = true;
        if(comorbidiyStroke.existIn != null) {
          chronicStrokeDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyStroke.existIn));
          allChronicDiseases.add('${'label_stroke'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyStroke.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_stroke'.tr}; N/A');
        }
      }
    } catch(e) {}

    try {
      var comorbidiyCancer = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.CANCER.value).first;
      if(comorbidiyCancer != null) {
        hasChronicCancer.value = true;
        if(comorbidiyCancer.existIn != null) {
          chronicCancerDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyCancer.existIn));
          allChronicDiseases.add('${'label_cancer'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyCancer.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_cancer'.tr}; N/A');
        }
      }
    } catch(e) {}


    try {
      var comorbidiyDisability = comorbidities?.where((element) => element.comorbidity?.id == ComorbidityEnum.DISABILITY.value).first;
      if(comorbidiyDisability != null) {
        hasChronicDisability.value = true;
        if(comorbidiyDisability.existIn != null) {
          chronicDisabilityDurationDateController = TextEditingController(text: CustomDateUtils.format(comorbidiyDisability.existIn));
          allChronicDiseases.add('${'label_disability'.tr}; ${CustomDateUtils.getYearFromLong(comorbidiyDisability.existIn)} Years');
        } else {
          allChronicDiseases.add('${'label_disability'.tr}; N/A');
        }
      }
    } catch(e) {}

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

    List<DrugHistory>? drugHistoryList = userProfile.value.drugHistoryList;
    if(drugHistoryList == null || drugHistoryList.isEmpty) {
      currentMedicationMedicineNameControllers.add(TextEditingController());
      currentMedicationMedicineDoseTypeControllers.add(TextEditingController());
      currentMedicationMedicineDoseDateControllers.add(TextEditingController());
      currentMedicationMedicineNameFieldWidgetList.add(true);
    } else {
      isCurrentMedication.value = true;
      for (var element in drugHistoryList) {
        currentMedicationMedicineNameControllers.add(TextEditingController(text: element.medicineName));
        currentMedicationMedicineDoseTypeControllers.add(TextEditingController(text: element.type));
        currentMedicationMedicineDoseDateControllers.add(TextEditingController(text: CustomDateUtils.format(DateTime.now().subtract(Duration(days: element.durationTime??0)).millisecondsSinceEpoch)));
        currentMedicationMedicineNameFieldWidgetList.add(true);
        allCurrentMedication.add('${element.medicineName}; ${element.type}; ${element.durationTime} days');
      }
    }
    if(allCurrentMedication.isEmpty) allCurrentMedication.add('no'.tr);

    //pregnancy
    hasPregnancy.value = userProfile.value.pregnant;
    if(hasPregnancy.value??false) {
      pregnancyLMPDateController = TextEditingController(text: CustomDateUtils.format(userProfile.value.lmpDate));
      pregnancyEDDDateController = TextEditingController(text: CustomDateUtils.format(userProfile.value.eddDate));
    } else {
      pregnancyLMPDateController = TextEditingController();
      pregnancyEDDDateController = TextEditingController();
    }

    //injuries
    allInjuries.clear();
    previousInjuryDateControllers.clear();
    previousInjuryTypeControllers.clear();
    previousInjuryDescriptionControllers.clear();
    previousInjuryFieldWidgetList.clear();

    List<Injury>? injuries = userProfile.value.injuries;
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


    //surgery
    allSurgeries.clear();
    surgeryDateControllers.clear();
    surgeryNameControllers.clear();
    surgeryFieldWidgetList.clear();

    List<Surgery>? surgeries = userProfile.value.surgeries;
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
    if(hasChronicDiabatic.value == null) {
      errorMesage = 'DM'.tr;
    } else if(hasChronicDiabatic.value == true && (chronicDiabaticDurationDateController.text.isEmpty || chronicDiabaticDurationDateController.text == 'N/A')) {
      errorMesage = 'DM date'.tr;
    } else if(hasChronicHypertensive.value == null) {
      errorMesage = 'ht'.tr;
    } else if(hasChronicHypertensive.value == true && (chronicHypertensiveDurationDateController.text.isEmpty || chronicHypertensiveDurationDateController.text == 'N/A')) {
      errorMesage = 'ht date'.tr;
    } else if(hasChronicAsthma.value == true && (chronicAsthmaDurationDateController.text.isEmpty || chronicAsthmaDurationDateController.text == 'N/A')) {
      errorMesage = 'asma date'.tr;
    } else if(hasChronicCOPD.value == true && (chronicHypertensiveDurationDateController.text.isEmpty || chronicCOPDDurationDateController.text == 'N/A')) {
      errorMesage = 'copd date'.tr;
    } else if(hasChronicKidneyDisease.value == true && (chronicKidneyDiseaseDurationDateController.text.isEmpty || chronicKidneyDiseaseDurationDateController.text == 'N/A')) {
      errorMesage = 'kidney date'.tr;
    } else if(hasChronicHeartDisease.value == true && (chronicHeartDiseaseDurationDateController.text.isEmpty || chronicHeartDiseaseDurationDateController.text == 'N/A')) {
      errorMesage = 'heart date'.tr;
    } else if(hasChronicStroke.value == true && (chronicStrokeDurationDateController.text.isEmpty || chronicStrokeDurationDateController.text == 'N/A')) {
      errorMesage = 'Stroke date'.tr;
    } else if(hasChronicCancer.value == true && (chronicCancerDurationDateController.text.isEmpty || chronicCancerDurationDateController.text == 'N/A')) {
      errorMesage = 'Cancer date'.tr;
    } else if(hasChronicDisability.value == true && allDisabilities.isEmpty) {
      errorMesage = 'Disability select'.tr;
    } else if(hasChronicDisability.value == true && (chronicDisabilityDurationDateController.text.isEmpty || chronicDisabilityDurationDateController.text == 'N/A')) {
      errorMesage = 'Disability date'.tr;
    }

    if(errorMesage.isEmpty) {
      return true;
    } else {
      CMEDToastUtils.showErrorToast(errorMesage);
      return false;
    }

  }

  bool currentMedicationInputValidator() {
    for (var element in currentMedicationMedicineNameControllers) {
      if(element.text.isEmpty) {
        CMEDToastUtils.showErrorToast('required name'.tr);
        return false;
      }
    }
    return true;
  }

  bool allergyInputValidator() {
    if (isLoading.isTrue) return false;
    final isValid = formKey.currentState!.validate();
    if (!isValid) return true;

    return false;
  }

  bool pregnantInputValidator() {
    if(hasPregnancy.value??false){
      if(pregnancyLMPDateController.text.isEmpty || pregnancyLMPDateController.text == 'N/A') {
        CMEDToastUtils.showErrorToast('required date'.tr);
        return false;
      } else  if(pregnancyEDDDateController.text.isEmpty || pregnancyEDDDateController.text == 'N/A') {
        CMEDToastUtils.showErrorToast('required date'.tr);
        return false;
      }
    }
    return true;
  }

  bool injuryInputValidator() {
    for (var element in previousInjuryDateControllers) {
      if(element.text.isEmpty) {
        CMEDToastUtils.showErrorToast('required date'.tr);
        return false;
      }
    }
    for (var element in previousInjuryTypeControllers) {
      if(element.text.isEmpty) {
        CMEDToastUtils.showErrorToast('required type'.tr);
        return false;
      }
    }
    return true;
  }

  bool surgeryInputValidator() {
    for (var element in surgeryDateControllers) {
      if(element.text.isEmpty) {
        CMEDToastUtils.showErrorToast('required date'.tr);
        return false;
      }
    }
    return true;
  }

  updateAllergicProfile() async {
    if(allergyInputValidator()) {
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
  }

  updateChronicDiseasesProfile() async {
    if(chronicDiseasesInputValidator()) {
      formKey.currentState!.save();
      List<Comorbidities>? comorbidities = [];

      if(hasChronicDiabatic.value == true) {
        comorbidities.add(
            Comorbidities(
              existIn: DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicDiabaticDurationDateController.text).millisecondsSinceEpoch,
              comorbidity: Comorbidity(
                name: ComorbidityEnum.DM.name,
                id: ComorbidityEnum.DM.value,
              )
            )
        );
      }

      if(hasChronicHypertensive.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicHypertensiveDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.HTN.name,
                  id: ComorbidityEnum.HTN.value,
                )
            )
        );
      }

      if(hasChronicAsthma.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicAsthmaDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.ASTHMA.name,
                  id: ComorbidityEnum.ASTHMA.value,
                )
            )
        );
      }

      if(hasChronicCOPD.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicCOPDDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.COPD.name,
                  id: ComorbidityEnum.COPD.value,
                )
            )
        );
      }

      if(hasChronicKidneyDisease.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicKidneyDiseaseDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.CKD.name,
                  id: ComorbidityEnum.CKD.value,
                )
            )
        );
      }

      if(hasChronicHeartDisease.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicHeartDiseaseDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.CVD.name,
                  id: ComorbidityEnum.CVD.value,
                )
            )
        );
      }

      if(hasChronicStroke.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicStrokeDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.STROKE.name,
                  id: ComorbidityEnum.STROKE.value,
                )
            )
        );
      }

      if(hasChronicCancer.value == true) {
        comorbidities.add(
            Comorbidities(
                existIn:DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(chronicCancerDurationDateController.text).millisecondsSinceEpoch,
                comorbidity: Comorbidity(
                  name: ComorbidityEnum.CANCER.name,
                  id: ComorbidityEnum.CANCER.value,
                )
            )
        );
      }

      if(hasChronicDisability.value == true) {
        comorbidities.add(
            Comorbidities(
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

        userProfile.value.disabilities = selectedDisabilities;
      } else {
        userProfile.value.disabilities = [];
      }


      userProfile.value.comorbidities = comorbidities;

      updateCustomProfile();
    }
  }

  updatePregnantProfile() async {
    if(pregnantInputValidator()) {
      formKey.currentState!.save();
      userProfile.value.pregnant = hasPregnancy.value;
      if(hasPregnancy.value??false) {
        userProfile.value.lmpDate = DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(pregnancyLMPDateController.text).millisecondsSinceEpoch;
        userProfile.value.eddDate = DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(pregnancyEDDDateController.text).millisecondsSinceEpoch;
      } else {
        userProfile.value.lmpDate = null;
        userProfile.value.eddDate = null;
      }
      updateCustomProfile();
    }
  }

  updateCurrentMedicationProfile() async {
    if(currentMedicationInputValidator()) {
      if(isCurrentMedication.value == null || isCurrentMedication.value == false) {
        userProfile.value.drugHistoryList = [];
      } else {
        userProfile.value.drugHistoryList = [];
        for (var i = 0; i < currentMedicationMedicineNameFieldWidgetList.length; i++) {
          var drugHistory = DrugHistory(medicineName: currentMedicationMedicineNameControllers[i].text, type: currentMedicationMedicineDoseTypeControllers[i].text, durationUnit: "DAY", durationTime: DateTime.now().difference(DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(currentMedicationMedicineDoseDateControllers[i].text)).inDays);
          userProfile.value.drugHistoryList?.add(drugHistory);
        }
      }
      updateCustomProfile();
    }
  }

  updateInjuryProfile() async {
    if(injuryInputValidator()) {
      if(hasPreviousInjuries.value == null || hasPreviousInjuries.value == false) {
        userProfile.value.injuries = [];
      } else {
        userProfile.value.injuries = [];
        for (var i = 0; i < previousInjuryFieldWidgetList.length; i++) {
          var injury = Injury(previousInjury: true, injuryDate: DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(previousInjuryDateControllers[i].text).millisecondsSinceEpoch, injuryTypes: previousInjuryTypeControllers[i].text, description: previousInjuryDescriptionControllers[i].text );
          userProfile.value.injuries?.add(injury);
        }
      }
      updateCustomProfile();
    }
  }

  updateSurgeryProfile() async {
    if(surgeryInputValidator()) {
      if(hasSurgeries.value == null || hasSurgeries.value == false) {
        userProfile.value.surgeries = [];
      } else {
        userProfile.value.surgeries = [];
        for (var i = 0; i < surgeryFieldWidgetList.length; i++) {
          var sugery = Surgery(previousSurgery: true, surgeryDate: DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(surgeryDateControllers[i].text).millisecondsSinceEpoch, surgeryName: surgeryNameControllers[i].text );
          userProfile.value.surgeries?.add(sugery);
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
    currentMedicationMedicineNameControllers.removeAt(index);
    currentMedicationMedicineDoseTypeControllers.removeAt(index);
    currentMedicationMedicineNameFieldWidgetList.removeAt(index);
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
    previousInjuryDateControllers.removeAt(index);
    previousInjuryTypeControllers.removeAt(index);
    previousInjuryDescriptionControllers.removeAt(index);
    previousInjuryFieldWidgetList.removeAt(index);
  }

  addSurgeryItemWidget() {
    if(surgeryInputValidator()) {
      surgeryDateControllers.add(TextEditingController());
      surgeryNameControllers.add(TextEditingController());
      surgeryFieldWidgetList.add(true);
    }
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
