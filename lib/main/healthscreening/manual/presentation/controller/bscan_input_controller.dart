import 'package:age_calculator/age_calculator.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../enum/yes_no_enum.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../../utils/utils.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../../../telemedicine/data/telemedicine_repository.dart';
import '../../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../../useractivity/domain/dto/user_activity.dart';
import '../../domain/dto/bscan_input_dto.dart';


class BScanInputController extends IBaseController {
  final ScreeningReportRepository repository;

  BScanInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();
  var screeningReport = MeasurementDTO().obs;
  var pageSection = 1.obs;
  var lastPageSection = 11.obs;

  late TextEditingController dateController;
  late TextEditingController ageEditTextController;
  late TextEditingController heightInFeetEditTextController;
  late TextEditingController heightInInchEditTextController;
  late TextEditingController weightEditTextController;

  var selecteedMenstrualCycleYear = MasterDataDTO();
  var isMarried = RxnBool();
  var prfMarried = false;
  var hasChildren = RxnBool();
  var prfHaveChildren = false;
  var selecteedFirstChildBornYear = MasterDataDTO();
  bool? prfChildBreastFeed;
  var hasBCInFamilyMember = RxnBool();
  bool? prfBreastDisease;
  var bcInFamilly = false;
  var frfMother = false;
  var frfSister = false;
  var frfDaughter = false;
  var frfMaternalAunt = false;
  var frfMaternalGrandmother = false;
  var frfPaternalAunt = false;
  var frfPaternalGrandmother = false;
  int? bsaDiscomfortorArmpit;
  int? bsaAbnormalSizeOrChangeShape;
  int? bsaDimpledOrNippleLikeAnOrange;
  int? bsaWoundOrUlcerNippleForTwoMonth;
  int? bsaNippleTurnedInwardsNotOutwards;
  int? bsaDischargeFromNippleAsBloodOrPus;
  int? bsaRednessTtLastTwoWeeks;
  int? bsaLumpOrSwelling;
  var swellingInArmpit = RxnInt();
  int? bsaLumpOrSwellingInArmpit;


  List<MasterDataDTO> yesNoList = [
    MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
    MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
  ];

  List<MasterDataDTO> menstrualCycleYearList = [
    MasterDataDTO(labelEn: "08 years",labelBn: "০৮ বছর", value: 8),
    MasterDataDTO(labelEn: "09 years",labelBn: "০৯ বছর", value: 9),
    MasterDataDTO(labelEn: "10 years",labelBn: "১০ বছর", value: 10),
    MasterDataDTO(labelEn: "11 years",labelBn: "১১ বছর", value: 11),
    MasterDataDTO(labelEn: "12 years",labelBn: "১২ বছর", value: 12),
    MasterDataDTO(labelEn: "13 years",labelBn: "১৩ বছর", value: 13),
    MasterDataDTO(labelEn: "14 years",labelBn: "১৪ বছর", value: 14),
    MasterDataDTO(labelEn: "15 years",labelBn: "১৫ বছর", value: 15),
    MasterDataDTO(labelEn: "16 years",labelBn: "১৬ বছর", value: 16),
    MasterDataDTO(labelEn: "17 years",labelBn: "১৭ বছর", value: 17),
    MasterDataDTO(labelEn: "18 years",labelBn: "১৮ বছর", value: 18),
    MasterDataDTO(labelEn: "19 years",labelBn: "১৯ বছর", value: 19),
    MasterDataDTO(labelEn: "20 years",labelBn: "২০ বছর", value: 20),
    MasterDataDTO(labelEn: "21 years",labelBn: "২১ বছর", value: 21),
    MasterDataDTO(labelEn: "22 years",labelBn: "২২ বছর", value: 22),
  ];

  List<MasterDataDTO> firstChildBornYearList = [
    MasterDataDTO(labelEn: "10 years",labelBn: "১০ বছর", value: 10),
    MasterDataDTO(labelEn: "11 years",labelBn: "১১ বছর", value: 11),
    MasterDataDTO(labelEn: "12 years",labelBn: "১২ বছর", value: 12),
    MasterDataDTO(labelEn: "13 years",labelBn: "১৩ বছর", value: 13),
    MasterDataDTO(labelEn: "14 years",labelBn: "১৪ বছর", value: 14),
    MasterDataDTO(labelEn: "15 years",labelBn: "১৫ বছর", value: 15),
    MasterDataDTO(labelEn: "16 years",labelBn: "১৬ বছর", value: 16),
    MasterDataDTO(labelEn: "17 years",labelBn: "১৭ বছর", value: 17),
    MasterDataDTO(labelEn: "18 years",labelBn: "১৮ বছর", value: 18),
    MasterDataDTO(labelEn: "19 years",labelBn: "১৯ বছর", value: 19),
    MasterDataDTO(labelEn: "20 years",labelBn: "২০ বছর", value: 20),
    MasterDataDTO(labelEn: "21 years",labelBn: "২১ বছর", value: 21),
    MasterDataDTO(labelEn: "22 years",labelBn: "২২ বছর", value: 22),
    MasterDataDTO(labelEn: "23 years",labelBn: "২৩ বছর", value: 23),
    MasterDataDTO(labelEn: "24 years",labelBn: "২৪ বছর", value: 24),
    MasterDataDTO(labelEn: "25 years",labelBn: "২৫ বছর", value: 25),
    MasterDataDTO(labelEn: "26 years",labelBn: "২৬ বছর", value: 26),
    MasterDataDTO(labelEn: "27 years",labelBn: "২৭ বছর", value: 27),
    MasterDataDTO(labelEn: "28 years",labelBn: "২৮ বছর", value: 28),
    MasterDataDTO(labelEn: "29 years",labelBn: "২৯ বছর", value: 29),
    MasterDataDTO(labelEn: "30 years",labelBn: "৩০ বছর", value: 30),
    MasterDataDTO(labelEn: "31 years",labelBn: "৩১ বছর", value: 31),
    MasterDataDTO(labelEn: "32 years",labelBn: "৩২ বছর", value: 32),
    MasterDataDTO(labelEn: "33 years",labelBn: "৩৩ বছর", value: 33),
    MasterDataDTO(labelEn: "34 years",labelBn: "৩৪ বছর", value: 34),
    MasterDataDTO(labelEn: "35 years",labelBn: "৩৫ বছর", value: 35),
    MasterDataDTO(labelEn: "36 years",labelBn: "৩৬ বছর", value: 36),
    MasterDataDTO(labelEn: "37 years",labelBn: "৩৭ বছর", value: 37),
    MasterDataDTO(labelEn: "38 years",labelBn: "৩৮ বছর", value: 38),
    MasterDataDTO(labelEn: "39 years",labelBn: "৩৯ বছর", value: 39),
    MasterDataDTO(labelEn: "40 years",labelBn: "৪০ বছর", value: 40),
  ];

  List<MasterDataDTO> familyMemberRelationList = [
    MasterDataDTO(labelEn: "Mother",labelBn: "মা", value: 1),
    MasterDataDTO(labelEn: "Sister",labelBn: "বোন", value: 2),
    MasterDataDTO(labelEn: "Daughter",labelBn: "মেয়ে", value: 3),
    MasterDataDTO(labelEn: "Aunt (Maternal)",labelBn: "খালা", value: 4),
    MasterDataDTO(labelEn: "Grandmother (Maternal)",labelBn: "নানী", value: 5),
    MasterDataDTO(labelEn: "Aunt (Paternal)",labelBn: "ফুপু", value: 6),
    MasterDataDTO(labelEn: "Grandmother (Paternal)",labelBn: "দাদী", value: 7),
  ];

  ////////////////

  @override
  void onInit() {
    super.onInit();

    dateController = TextEditingController();
    ageEditTextController = TextEditingController(text: ageInYear.value.toString());
    weightEditTextController = TextEditingController();
    heightInFeetEditTextController = TextEditingController();
    heightInInchEditTextController = TextEditingController();

    var height = selectedUserDTO.value.loggedUserProfile?.height;
    if(height != null) {
      heightInFeetEditTextController.text = Utils.getFeetFromCentimeter(selectedUserDTO.value.loggedUserProfile?.height).toString();
      heightInInchEditTextController.text = Utils.getInchFromCentimeter(selectedUserDTO.value.loggedUserProfile?.height).toStringAsFixed(1);
    }
  }

  bool isValidInput() {
     return screeningReportFormKey.currentState!.validate();
  }


  nextPageSection() {
    bool error = false;
    bool rangeError = false;
    bool noSelectError = false;
    bool notValid = false;

    if(isValidInput()) {
      ageInYear.value = int.tryParse(ageEditTextController.text)??0;
      //page section 1
      if(pageSection.value == 1) {
        if(selecteedMenstrualCycleYear.value == null) {
          error = true;
          CMEDToastUtils.showErrorToast('label_bscan_menstrual_period_age'.tr );
        } else if(selecteedMenstrualCycleYear.value! > ageInYear.value) {
          rangeError = true;
          CMEDToastUtils.showErrorToast('label_bscan_menstrual_period_age'.tr );
        } else if(isMarried.value == null) {
          noSelectError = true;
          CMEDToastUtils.showErrorToast('label_bscan_prf_married'.tr );
        } else if(isMarried.value! && hasChildren.value == null) {
          noSelectError = true;
          CMEDToastUtils.showErrorToast('label_bscan_prf_have_children'.tr );
        } else if(isMarried.value! && hasChildren.value! && selecteedFirstChildBornYear.value == null) {
          error = true;
          CMEDToastUtils.showErrorToast('label_bscan_prf_first_child_birth_age'.tr );
        } else if(isMarried.value! && hasChildren.value! && selecteedFirstChildBornYear.value! > ageInYear.value) {
          rangeError = true;
          CMEDToastUtils.showErrorToast('label_bscan_prf_first_child_birth_age'.tr );
        } else if(isMarried.value! && hasChildren.value! && prfChildBreastFeed == null) {
          noSelectError = true;
          CMEDToastUtils.showErrorToast('label_bscan_prf_child_breastfeed'.tr );
        } else if(prfBreastDisease == null) {
          noSelectError = true;
          CMEDToastUtils.showErrorToast('label_bscan_prf_breast_disease'.tr );
        }
      }
      //page section 2
      if(pageSection.value == 2) {
        if(hasBCInFamilyMember.value == null) {
          noSelectError = true;
          CMEDToastUtils.showErrorToast('label_bscan_bc_in_familly'.tr );
        } else if(hasBCInFamilyMember.value! && !frfMother && !frfSister && !frfDaughter && !frfMaternalAunt && !frfMaternalGrandmother && !frfPaternalAunt && !frfPaternalGrandmother) {
          noSelectError = true;
          CMEDToastUtils.showErrorToast('label_bscan_bc_in_familly'.tr );
        }
      }
    } else {
      notValid = true;
    }

    if(rangeError){
      CMEDToastUtils.showErrorToast('error_message_invalid_range'.tr);
    } else if(!error && !noSelectError && !notValid && pageSection.value < lastPageSection.value){
      pageSection.value++;
    }
  }

  previousPageSection() {
    pageSection.value--;
  }


  void sendMeasurement() {
    if (isLoading.isTrue) return;

    sendUserActivity();
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BREAST_CANCER.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        // inputs: BscanInputDto(
        //   prfAge : double.parse(ageEditTextController.text),
        //   prfBmiHeights : double.parse(heightInFeetEditTextController.text)*12+double.parse(heightInInchEditTextController.text),
        //   prfBmiWeights : double.parse(weightEditTextController.text),
        //   prfMenstrualPeriodAge : selecteedMenstrualCycleYear.value,
        //   prfMarried : prfMarried ? 1: 0,
        //   prfHaveChildren : prfMarried && prfHaveChildren ? 1: 0,
        //   prfFirstChildBirthAge : prfMarried && prfHaveChildren ? selecteedFirstChildBornYear.value : 0.0,
        //   prfChildBreastFeed : prfMarried && prfHaveChildren && prfChildBreastFeed == true ? 1 : 0,
        //   prfBreastDisease : prfBreastDisease == true ? 1 : 0,
        //   frfMother : bcInFamilly && frfMother ? 1 : 0,
        //   frfSister : bcInFamilly && frfSister ? 1 : 0,
        //   frfDaughter : bcInFamilly && frfDaughter ? 1 : 0,
        //   frfMaternalAunt : bcInFamilly && frfMaternalAunt ? 1 : 0,
        //   frfMaternalGrandmother : bcInFamilly && frfMaternalGrandmother ? 1 : 0,
        //   frfPaternalAunt : bcInFamilly && frfPaternalAunt ? 1 : 0,
        //   frfPaternalGrandmother : bcInFamilly && frfPaternalGrandmother ? 1 : 0,
        //   bsaDiscomfortorArmpit : bsaDiscomfortorArmpit??0,
        //   bsaAbnormalSizeOrChangeShape : bsaAbnormalSizeOrChangeShape??0,
        //   bsaDimpledOrNippleLikeAnOrange : bsaDimpledOrNippleLikeAnOrange??0,
        //   bsaWoundOrUlcerNippleForTwoMonth : bsaWoundOrUlcerNippleForTwoMonth??0,
        //   bsaNippleTurnedInwardsNotOutwards : bsaNippleTurnedInwardsNotOutwards??0,
        //   bsaDischargeFromNippleAsBloodOrPus : bsaDischargeFromNippleAsBloodOrPus??0,
        //   bsaRednessTtLastTwoWeeks : bsaRednessTtLastTwoWeeks??0,
        //   bsaLumpOrSwelling : bsaLumpOrSwelling??0,
        //   bsaLumpOrSwellingInArmpit : bsaLumpOrSwellingInArmpit??0,
        // ).toJson()
    );

    Logger().e(measurement.toJson());

    repository
        .sendData(AllUrl.addMeasurementUrl(), (measurement).toJson())
        .then((value) {
      debugPrint(value?.toJson().toString());
      isLoading.value = false;
      if (value != null) {
        screeningReport.value = value;
        isSuccess.value = true;
      } else {
        isLoading.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    ageEditTextController.dispose();
    heightInFeetEditTextController.dispose();
    heightInInchEditTextController.dispose();
    weightEditTextController.dispose();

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

  canBack() {
    return pageSection.value <= 1;
  }
}
