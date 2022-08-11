import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';

class GetLabReportResponseDTO {
  List<LabReportDTO>? data;
  String? status;
  String? code;
  Pagination? pagination;

  GetLabReportResponseDTO({this.data, this.status, this.code, this.pagination});

  GetLabReportResponseDTO.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <LabReportDTO>[];
      json['data'].forEach((v) {
        data!.add(LabReportDTO.fromJson(v));
      });
    }
    pagination = json['pagination'] != null
        ? Pagination.fromJson(json['pagination'])
        : null;
    status = json['status'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (pagination != null) {
      data['pagination'] = pagination!.toJson();
    }
    data['status'] = status;
    data['code'] = code;
    return data;
  }
}

class Pagination {
  int? total;
  int? totalPage;
  int? page;
  int? itemPerPage;

  Pagination({this.total, this.totalPage, this.page, this.itemPerPage});

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    totalPage = json['totalPage'];
    page = json['page'];
    itemPerPage = json['itemPerPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total'] = total;
    data['totalPage'] = totalPage;
    data['page'] = page;
    data['itemPerPage'] = itemPerPage;
    return data;
  }
}
