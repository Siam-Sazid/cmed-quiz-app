import 'package:cmed_user_app_flutter/base/base_dto.dart';

class UnviewedNotificationDTO extends BaseDTO{
  int? unviewed;


  UnviewedNotificationDTO(
  this.unviewed,);

  UnviewedNotificationDTO.fromJson(Map<String, dynamic> json) {
    unviewed = json['unviewed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['unviewed'] = unviewed;
    return data;
  }

  static List<UnviewedNotificationDTO> listFromJson(list) =>
      List<UnviewedNotificationDTO>.from(list.map((x) => UnviewedNotificationDTO.fromJson(x)));
}