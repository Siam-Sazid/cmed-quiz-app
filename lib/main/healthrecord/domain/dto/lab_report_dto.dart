import '../../../../base/base_dto.dart';

class LabReportDTO extends BaseDTO {
  int? id;
  String? name;
  String? facilityName;
  String? fileLink;
  String? fileType;
  String? reportName;
  String? labName;
  String? uploadedBy;
  int? userId;
  int? reportDate;
  int? lastUpdated;
  int? createdAt;
  String? uuid;


  LabReportDTO(
      this.id,
      this.name,
      this.facilityName,
      this.fileLink,
      this.fileType,
      this.reportName,
      this.labName,
      this.uploadedBy,
      this.userId,
      this.reportDate,
      this.lastUpdated,
      this.createdAt,
      this.uuid);

  LabReportDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    facilityName = json['facility_name'];
    fileLink = json['file_link'];
    fileType = json['file_type'];
    reportName = json['report_name'];
    labName = json['lab_name'];
    uploadedBy = json['uploaded_by'];
    userId = json['user_id'];
    reportDate = json['report_date'];
    lastUpdated = json['last_updated'];
    createdAt = json['created_at'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['facility_name'] = facilityName;
    data['file_link'] = fileLink;
    data['file_link'] = fileType;
    data['report_name'] = reportName;
    data['lab_name'] = labName;
    data['uploaded_by'] = uploadedBy;
    data['user_id'] = userId;
    data['report_date'] = reportDate;
    data['last_updated'] = lastUpdated;
    data['created_at'] = createdAt;
    data['uuid'] = uuid;
    return data;
  }

  static List<LabReportDTO> listFromJson(list) =>
      List<LabReportDTO>.from(list.map((x) => LabReportDTO.fromJson(x)));
}