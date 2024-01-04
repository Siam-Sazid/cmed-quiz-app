


class QuestionsDTO{
  int? id;
  int? number;
  String? question;
  List<String>? options;
  String? correct_answer;
  bool? isSelected;


  QuestionsDTO({this.id, this.number, this.question, this.options,this.correct_answer,this.isSelected});

  QuestionsDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    number = json['number'];
    question = json['question'];
    options = json['options'] != null ? json['options'].cast<String>() : [];
    correct_answer = json['correct_answer'];
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
   data['number']=number;
    data['question']=question;

    data['options'] = options;
    data['correct_answer']=correct_answer;
    return data;

  }

  static List<QuestionsDTO> listFromJson(list) => List<QuestionsDTO>.from(list.map((x) => QuestionsDTO.fromJson(x)));

  bool isOptionCorrect(String selectedOption) {
    return correct_answer == selectedOption;
  }


}




