import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/utils.dart';
import '../../../../../widget/ads/data/i_ads_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../../manual/measurementconstants.dart';

class BMIAutoInputController extends IBaseController{

  BMIAutoInputController();

  late TextEditingController heightInFeetEditTextController;
  late TextEditingController heightInInchEditTextController;
  late TextEditingController heightInCentimeterEditTextController;
  var weightUnit = BmiUnit.KG.name.obs;
  var heightUnit = BmiUnit.FEET_INCH.name.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    heightInFeetEditTextController = TextEditingController();
    heightInInchEditTextController = TextEditingController();
    heightInCentimeterEditTextController = TextEditingController();
  }


  num getHeightInCentimeter() {
    if (heightUnit.value == BmiUnit.CENTIMETER.name &&
        heightInCentimeterEditTextController.value.text.isNotEmpty) {
      return double.parse(heightInCentimeterEditTextController.value.text);
    } else if (heightInFeetEditTextController.value.text.isNotEmpty) {
      return ((double.parse(heightInFeetEditTextController.value.text) * 12.0) +
          double.parse(heightInInchEditTextController.value.text)) *
          2.54;
    } else {
      return 0;
    }
  }

  toggleHeightUnit() {
    if (heightUnit.value == BmiUnit.FEET_INCH.name) {
      var value = getHeightInCentimeter();
      heightUnit.value = BmiUnit.CENTIMETER.name;
      heightInCentimeterEditTextController.text =
          value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
    } else {
      heightUnit.value = BmiUnit.FEET_INCH.name;
      var feet = Utils.getFeetFromCentimeter(
          double.parse(heightInCentimeterEditTextController.value.text));
      heightInFeetEditTextController.text =
          feet.toStringAsFixed(feet.truncateToDouble() == feet ? 0 : 0);

      var inch = Utils.getInchFromCentimeter(
          double.parse(heightInCentimeterEditTextController.value.text));
      heightInInchEditTextController.text = inch
          .toStringAsFixed(inch.truncateToDouble() == inch ? 0 : 2)
          .replaceAll(".00", "");
    }
  }

  String? validateHeightInCentimeter(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
        double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInFeet(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
        double.parse(value), MeasurementConstant.HEIGHT_FEET_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInInch(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
        double.parse(value), MeasurementConstant.HEIGHT_INCH_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }


}