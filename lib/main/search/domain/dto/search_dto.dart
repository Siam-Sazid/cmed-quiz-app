import 'package:cmed_user_app_flutter/base/base_dto.dart';

class SearchDTO extends BaseDTO{
  int? id;
  String? name;
  String? address;

  SearchDTO({this.id, this.name, this.address});

  SearchDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['address'] = address;
    return data;
  }

  static List<SearchDTO> listFromJson(list) =>
      List<SearchDTO>.from(list.map((x) => SearchDTO.fromJson(x)));
}