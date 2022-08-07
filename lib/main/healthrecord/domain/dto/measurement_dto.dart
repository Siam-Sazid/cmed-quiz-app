import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/result_dto.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';

import '../../../../base/base_dto.dart';

class MeasurementDTO extends BaseDTO {
  Map<String, String>? inputs;
  String? meta;

  // Null? ecgsymps;
  int? outcome;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? memberId;
  int? appId;
  int? clientId;
  int? userId;
  String? userUuid;
  String? userFullName;
  String? userFullNameBn;
  String? userPhoneNumber;
  int? userDateOfBirth;
  MasterDataDTO? userBloodGroup;
  int? gender;
  String? userEmail;
  String? userNid;
  int? measurementTypeCodeId;
  String? measurementTypeName;
  String? measurementTypeCode;
  Null? bundleId;
  ResultDTO? result;
  int? measuredAt;
  Map<String, String>? inputsWithUnit;
  String? ecgGraphValue;
  String? tag;

  // Location? location;
  bool? offline;
  int? createdById;
  String? createdByUuid;
  int? companyId;

  MeasurementDTO(this.id, this.userId, this.inputs, this.measurementTypeCodeId,
      this.measuredAt,
      {this.meta,
      this.outcome,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.memberId,
      this.appId,
      this.clientId,
      this.userUuid,
      this.userFullName,
      this.userFullNameBn,
      this.userPhoneNumber,
      this.userDateOfBirth,
      this.userBloodGroup,
      this.gender,
      this.userEmail,
      this.userNid,
      this.measurementTypeName,
      this.measurementTypeCode,
      this.bundleId,
      this.result,
      this.inputsWithUnit,
      this.ecgGraphValue,
      this.tag,
      this.offline,
      this.createdById,
      this.createdByUuid,
      this.companyId});

  MeasurementDTO.fromJson(Map<String, dynamic> json) {
    inputs =
        // json['inputs'] != null ? Map.fromJson(json['inputs']) : null;
        meta = json['meta'];
    // ecgsymps = json['ecgsymps'];
    outcome = json['outcome'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    memberId = json['member_id'];
    appId = json['app_id'];
    clientId = json['client_id'];
    userId = json['user_id'];
    userUuid = json['user_uuid'];
    userFullName = json['user_full_name'];
    userFullNameBn = json['user_full_name_bn'];
    userPhoneNumber = json['user_phone_number'];
    userDateOfBirth = json['user_date_of_birth'];
    userBloodGroup = json['user_blood_group'] != null
        ? MasterDataDTO.fromJson(json['user_blood_group'])
        : null;
    gender = json['gender'];
    userEmail = json['user_email'];
    userNid = json['user_nid'];
    measurementTypeCodeId = json['measurement_type_code_id'];
    measurementTypeName = json['measurement_type_name'];
    measurementTypeCode = json['measurement_type_code'];
    bundleId = json['bundle_id'];
    result = json['result'] != null ? ResultDTO.fromJson(json['result']) : null;
    measuredAt = json['measured_at'];
    // inputsWithUnit = json['inputs_with_unit'] != null
    //     ? Map.fromJson(json['inputs_with_unit'])
    //     : null;
    ecgGraphValue = json['ecg_graph_value'];
    tag = json['tag'];
    // location = json['location'] != null
    //     ? new Location.fromJson(json['location'])
    //     : null;
    offline = json['offline'];
    createdById = json['created_by_id'];
    createdByUuid = json['created_by_uuid'];
    companyId = json['company_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    // if (inputs != null) {
    //   data['inputs'] = inputs!.toJson();
    // }
    data['meta'] = meta;
    // data['ecgsymps'] = ecgsymps;
    data['outcome'] = outcome;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['member_id'] = memberId;
    data['app_id'] = appId;
    data['client_id'] = clientId;
    data['user_id'] = userId;
    data['user_uuid'] = userUuid;
    data['user_full_name'] = userFullName;
    data['user_full_name_bn'] = userFullNameBn;
    data['user_phone_number'] = userPhoneNumber;
    data['user_date_of_birth'] = userDateOfBirth;
    if (userBloodGroup != null) {
      data['user_blood_group'] = userBloodGroup!.toJson();
    }
    data['gender'] = gender;
    data['user_email'] = userEmail;
    data['user_nid'] = userNid;
    data['measurement_type_code_id'] = measurementTypeCodeId;
    data['measurement_type_name'] = measurementTypeName;
    data['measurement_type_code'] = measurementTypeCode;
    data['bundle_id'] = bundleId;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    data['measured_at'] = measuredAt;
    // if (inputsWithUnit != null) {
    //   data['inputs_with_unit'] = inputsWithUnit!.toJson();
    // }
    data['ecg_graph_value'] = ecgGraphValue;
    data['tag'] = tag;
    // if (location != null) {
    //   data['location'] = location!.toJson();
    // }
    data['offline'] = offline;
    data['created_by_id'] = createdById;
    data['created_by_uuid'] = createdByUuid;
    data['company_id'] = companyId;
    return data;
  }

  static List<MeasurementDTO> listFromJson(list) =>
      List<MeasurementDTO>.from(list.map((x) => MeasurementDTO.fromJson(x)));
}
