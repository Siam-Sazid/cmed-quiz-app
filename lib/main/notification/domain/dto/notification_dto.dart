import 'package:cmed_user_app_flutter/base/base_dto.dart';

class NotificationDTO extends BaseDTO{
  int? id;
  String? title;
  String? subtitle;
  String? description;
  String? imageUrl;
  int? date;


  NotificationDTO(this.id, this.title, this.subtitle, this.description,
      this.imageUrl, this.date);

  NotificationDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    subtitle = json['subtitle'];
    description = json['description'];
    imageUrl = json['imageUrl'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['subtitle'] = subtitle;
    data['description'] = description;
    data['imageUrl'] = imageUrl;
    data['date'] = date;
    return data;
  }

  static List<NotificationDTO> listFromJson(list) =>
      List<NotificationDTO>.from(list.map((x) => NotificationDTO.fromJson(x)));
}