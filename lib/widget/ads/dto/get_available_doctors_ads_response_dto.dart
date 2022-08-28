import 'package:cmed_user_app_flutter/widget/ads/dto/doctor_info_dto.dart';

import '../../../../base/base_get_response_dto.dart';

class GetAvailableDoctorResponseDTO {
  List<DoctorInfoDTO>? content;
  Pageable? pageable;
  int? totalElements;
  bool? last;
  int? totalPages;
  int? size;
  int? number;
  Sort? sort;
  int? numberOfElements;
  bool? first;
  bool? empty;

  GetAvailableDoctorResponseDTO(
      {this.content,
        this.pageable,
        this.totalElements,
        this.last,
        this.totalPages,
        this.size,
        this.number,
        this.sort,
        this.numberOfElements,
        this.first,
        this.empty});

  GetAvailableDoctorResponseDTO.fromJson(Map<String, dynamic> json) {
    if (json['content'] != null) {
      content = <DoctorInfoDTO>[];
      json['content'].forEach((v) {
        content!.add(DoctorInfoDTO.fromJson(v));
      });
    }
    pageable =
    json['pageable'] != null ? Pageable.fromJson(json['pageable']) : null;
    totalElements = json['totalElements'];
    last = json['last'];
    totalPages = json['totalPages'];
    size = json['size'];
    number = json['number'];
    sort = json['sort'] != null ? Sort.fromJson(json['sort']) : null;
    numberOfElements = json['numberOfElements'];
    first = json['first'];
    empty = json['empty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (content != null) {
      data['content'] = content!.map((v) => v.toJson()).toList();
    }
    if (pageable != null) {
      data['pageable'] = pageable!.toJson();
    }
    data['totalElements'] = totalElements;
    data['last'] = last;
    data['totalPages'] = totalPages;
    data['size'] = size;
    data['number'] = number;
    if (sort != null) {
      data['sort'] = sort!.toJson();
    }
    data['numberOfElements'] = numberOfElements;
    data['first'] = first;
    data['empty'] = empty;
    return data;
  }
}