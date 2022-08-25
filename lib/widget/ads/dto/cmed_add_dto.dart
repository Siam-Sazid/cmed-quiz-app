import 'package:cmed_user_app_flutter/base/base_dto.dart';

import '../../../env/environment.dart';

class CmedAddDTO extends BaseDTO{
  int? id;
  String? title;
  String? image;
  String? url;
  String? videoUrlCode;

  CmedAddDTO({this.id, this.title,this.image,this.url,this.videoUrlCode});

  CmedAddDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    image = json['video_thumb_url'];
    url = json['video_url'];
    videoUrlCode = json['video_url_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['video_thumb_url'] = image;
    data['video_url'] = url;
    data['video_url_code'] = videoUrlCode;
    return data;
  }

  String getProfileImage(){
    return "${Environment.environment?.baseUrl}$image";
  }

  static List<CmedAddDTO> listFromJson(list) => List<CmedAddDTO>.from(list.map((x) => CmedAddDTO.fromJson(x)));
}