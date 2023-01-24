import 'package:cmed_user_app_flutter/base/base_dto.dart';


class CompanyDTO extends BaseDTO {
  int? companyId;
  String? companyUuid;
  int? companyUserId;
  String? companyName;
  String? type;
  bool? isTelemedicineAllowed;

  CompanyDTO(
      {this.companyId,
      this.companyUuid,
      this.companyUserId,
      this.companyName,
      this.type,
      this.isTelemedicineAllowed});

  CompanyDTO.fromJson(Map<String,dynamic> json){
    companyId = json['company_id'];
    companyUuid = json['company_uuid'];
    companyUserId = json['company_user_id'];
    companyName = json['company_name'];
    type = json['type'];
    isTelemedicineAllowed = json['is_telemedicine_allowed'];
  }

  Map<String, dynamic> toJson() {
    Map<String,dynamic> data = <String,dynamic>{};
    data['company_id'] = companyId;
    data['company_uuid'] = companyUuid;
    data['company_user_id'] = companyUserId;
    data['company_name'] = companyName;
    data['type'] = type;
    data['is_telemedicine_allowed'] = isTelemedicineAllowed;
    return data;
  }

  static List<CompanyDTO> listFromJson(list) =>
      List<CompanyDTO>.from(list.map((x) => CompanyDTO.fromJson(x)));

}
