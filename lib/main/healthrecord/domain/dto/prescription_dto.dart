import 'package:cmed_user_app_flutter/base/base_dto.dart';

class PrescriptionDTO extends BaseDTO{
  String? patientName;
  int? prescribeDate;

  PrescriptionDTO({this.patientName, this.prescribeDate});
}