import 'package:cmed_user_app_flutter/base/base_dto.dart';

class FaqDTO extends BaseDTO{
  int? id;
  String? question;
  String? answer;


  FaqDTO(this.id, this.question, this.answer);

  FaqDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    answer = json['answer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['question'] = question;
    data['answer'] = answer;
    return data;
  }

  static List<FaqDTO> listFromJson(list) =>
      List<FaqDTO>.from(list.map((x) => FaqDTO.fromJson(x)));
}