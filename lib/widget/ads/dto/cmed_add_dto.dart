import 'package:cmed_user_app_flutter/base/base_dto.dart';

class CmedAddDTO extends BaseDTO{
  int? id;
  String? title;
  String? image;
  String? url;

  CmedAddDTO({this.id, this.title,this.image,this.url});

  CmedAddDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    image = json['image'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['image'] = image;
    data['url'] = url;
    return data;
  }

  static List<CmedAddDTO> listFromJson(list) =>
      List<CmedAddDTO>.from(list.map((x) => CmedAddDTO.fromJson(x)));
}