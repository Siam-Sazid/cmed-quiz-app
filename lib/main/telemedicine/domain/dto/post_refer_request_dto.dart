import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/refer_dto.dart';

class PostReferRequestDTO {

  ReferDTO referDTO;
  PostReferRequestDTO(this.referDTO);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = referDTO.toJson();
    return data;
  }
}
