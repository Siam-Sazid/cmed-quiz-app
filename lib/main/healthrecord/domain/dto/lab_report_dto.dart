import 'prescription_and _lab_report_base_dto.dart';

class LabReportDTO extends PrescriptionAndLabReportBaseDto {
  String? name;
  int? referralId;
  int? id;
  String? uuid;
  @override
  int? createdAt;
  int? lastUpdated;
  String? facilityName;
  int? reportDate;
  String? fileLink;
  String? fileType;
  int? userId;
  int? prescriptionId;
  String? doctorName;
  String? reportName;
  String? labName;
  int? prescriptionDate;
  String? uploadedBy;

  LabReportDTO(
      {this.name,
      this.referralId,
      this.id,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.facilityName,
      this.reportDate,
      this.fileLink,
      this.fileType,
      this.userId,
      this.prescriptionId,
      this.doctorName,
      this.reportName,
      this.labName,
      this.prescriptionDate,
      this.uploadedBy});

  LabReportDTO.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    referralId = json['referralId'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    facilityName = json['facility_name'];
    reportDate = json['report_date'];
    fileLink = json['file_link'];
    fileType = json['file_type'];
    userId = json['user_id'];
    prescriptionId = json['prescription_id'];
    doctorName = json['doctor_name'];
    reportName = json['report_name'];
    labName = json['lab_name'];
    prescriptionDate = json['prescription_date'];
    uploadedBy = json['uploaded_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['referralId'] = referralId;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['facility_name'] = facilityName;
    data['report_date'] = reportDate;
    data['file_link'] = fileLink;
    data['file_type'] = fileType;
    data['user_id'] = userId;
    data['prescription_id'] = prescriptionId;
    data['doctor_name'] = doctorName;
    data['report_name'] = reportName;
    data['lab_name'] = labName;
    data['prescription_date'] = prescriptionDate;
    data['uploaded_by'] = uploadedBy;
    return data;
  }

  int? getReportDate(){
    if(fileType?.toUpperCase() == LAB_REPORT) {
      return reportDate;
    } else {
      return prescriptionDate;
    }
  }

  static List<LabReportDTO> listFromJson(list) =>
      List<LabReportDTO>.from(list.map((x) => LabReportDTO.fromJson(x)));

  @override
  int getItemType() {
    return PrescriptionAndLabReportBaseDto.VIEW_TYPE_LAB_REPORT;
  }
}

const String LAB_REPORT = "LAB_REPORT";
