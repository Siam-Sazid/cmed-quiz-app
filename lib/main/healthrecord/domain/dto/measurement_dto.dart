import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import '../../../../base/base_dto.dart';
import '../../../../common/dto/location_dto.dart';

class MeasurementDTO  extends BaseDTO {
  Map<String,dynamic>? inputs;
  String? meta;
  String? ecgsymps;
  int? outcome;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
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
  int? bundleId;
  ResultDTO? result;
  int? measuredAt;
  String? ecgGraphValue;
  String? tag;
  Location? location;
  bool? offline;
  String? createdByUuid;
  int? companyId;

  MeasurementDTO(
      {this.inputs,
        this.meta,
        this.ecgsymps,
        this.outcome,
        this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.createdById,
        this.updatedById,
        this.memberId,
        this.appId,
        this.clientId,
        this.userId,
        this.userUuid,
        this.userFullName,
        this.userFullNameBn,
        this.userPhoneNumber,
        this.userDateOfBirth,
        this.userBloodGroup,
        this.gender,
        this.userEmail,
        this.userNid,
        this.measurementTypeCodeId,
        this.measurementTypeName,
        this.measurementTypeCode,
        this.bundleId,
        this.result,
        this.measuredAt,
        this.ecgGraphValue,
        this.tag,
        this.location,
        this.offline,
        this.createdByUuid,
        this.companyId});

  MeasurementDTO.fromJson(Map<String, dynamic> json) {
    inputs = json['inputs'];
    meta = json['meta'];
    ecgsymps = json['ecgsymps'];
    outcome = json['outcome'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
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
    ecgGraphValue = json['ecg_graph_value'];
    tag = json['tag'];
    location =
    json['location'] != null ? Location.fromJson(json['location']) : null;
    offline = json['offline'];
    createdByUuid = json['created_by_uuid'];
    companyId = json['company_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (inputs != null) {
      data['inputs'] = inputs;
    }
    data['meta'] = meta;
    data['ecgsymps'] = ecgsymps;
    data['outcome'] = outcome;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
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

    data['ecg_graph_value'] = ecgGraphValue;
    data['tag'] = tag;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['offline'] = offline;
    data['created_by_uuid'] = createdByUuid;
    data['company_id'] = companyId;
    return data;
  }

  static List<MeasurementDTO> listFromJson(list) => List<MeasurementDTO>.from(list.map((x) => MeasurementDTO.fromJson(x)));

}

class ResultDTO extends BaseDTO {
  double? value;
  String? status;
  String? severity;
  String? remarks;
  String? suggestion;
  String? suggestionBn;
  String? engAdvice;
  String? bnAdvice;
  String? colorCode;
  String? statusBn;


  ResultDTO(
      this.value,
      this.status,
      this.severity,
      this.remarks,
      this.suggestion,
      this.suggestionBn,
      this.engAdvice,
      this.bnAdvice,
      this.colorCode,
      this.statusBn);

  ResultDTO.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    status = json['status'];
    severity = json['severity'];
    remarks = json['remarks'];
    suggestion = json['suggestion'];
    suggestionBn = json['suggestion_bn'];
    engAdvice = json['eng_advice'];
    bnAdvice = json['bn_advice'];
    colorCode = json['color_code'];
    statusBn = json['status_bn'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['value'] = value;
    data['status'] = status;
    data['severity'] = severity;
    data['remarks'] = remarks;
    data['suggestion'] = suggestion;
    data['suggestion_bn'] = suggestionBn;
    data['eng_advice'] = engAdvice;
    data['bn_advice'] = bnAdvice;
    data['color_code'] = colorCode;
    data['status_bn'] = statusBn;
    return data;
  }

  static List<ResultDTO> listFromJson(list) => List<ResultDTO>.from(list.map((x) => ResultDTO.fromJson(x)));
}


