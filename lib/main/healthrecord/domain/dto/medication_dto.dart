// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/medicine_dto.dart';
//
// import '../../../../base/base_dto.dart';
//
// class MedicationDTO extends BaseDTO {
//   String? dosage;
//   String? durationTime;
//   String? durationUnit;
//   String? route;
//   String? medicationAdvice;
//   int? prescriptionId;
//   int? id;
//   String? uuid;
//   int? createdAt;
//   int? lastUpdated;
//   MedicineDTO? medicine;
//
//   MedicationDTO.fromJson(Map<String, dynamic> json) {
//     dosage = json['dosage'];
//     durationTime = json['durationTime'];
//     durationUnit = json['durationUnit'];
//     route = json['route'];
//     medicationAdvice = json['medicationAdvice'];
//     prescriptionId = json['prescriptionId'];
//     id = json['id'];
//     uuid = json['uuid'];
//     createdAt = json['created_at'];
//     lastUpdated = json['last_updated'];
//     medicine = json['medicine'] != null
//         ? MedicineDTO.fromJson(json['medicine'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['dosage'] = dosage;
//     data['durationTime'] = durationTime;
//     data['durationUnit'] = durationUnit;
//     data['route'] = route;
//     data['medicationAdvice'] = medicationAdvice;
//     data['prescriptionId'] = prescriptionId;
//     data['id'] = id;
//     data['uuid'] = uuid;
//     data['created_at'] = createdAt;
//     data['last_updated'] = lastUpdated;
//     if (medicine != null) {
//       data['medicine'] = medicine!.toJson();
//     }
//     return data;
//   }
//
//   static List<MedicationDTO> listFromJson(list) =>
//       List<MedicationDTO>.from(list.map((x) => MedicationDTO.fromJson(x)));
// }