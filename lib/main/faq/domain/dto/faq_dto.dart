import 'package:cmed_user_app_flutter/base/base_dto.dart';

class FaqDTO extends BaseDTO{
  int? id;
  String? questionEn;
  String? questionBn;
  String? answerEn;
  String? answerBn;


  FaqDTO(this.id, this.questionEn, this.questionBn, this.answerEn, this.answerBn);

  FaqDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    questionEn = json['questionEn'];
    questionBn = json['questionBn'];
    answerEn = json['answerEn'];
    answerBn = json['answerBn'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['questionEn'] = questionEn;
    data['questionBn'] = questionBn;
    data['answerEn'] = answerEn;
    data['answerBn'] = answerBn;
    return data;
  }

  static List<FaqDTO> listFromJson(list) =>
      List<FaqDTO>.from(list.map((x) => FaqDTO.fromJson(x)));
}