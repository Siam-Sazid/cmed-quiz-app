import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/refer_dto.dart';

class PostReferResponseDTO {
  ReferDTO? referDTO;
  String? status;
  String? code;

  PostReferResponseDTO({this.referDTO, this.status, this.code});

  PostReferResponseDTO.fromJson(Map<String, dynamic> json) {
    referDTO = json['data'] != null ? ReferDTO.fromJson(json['data']) : null;
    status = json['status'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['code'] = code;
    if (referDTO != null) {
      data['data'] = referDTO?.toJson();
    }
    return data;
  }
}
