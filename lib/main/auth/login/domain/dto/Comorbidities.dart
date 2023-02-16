import 'Comorbidity.dart';

class Comorbidities {
  Comorbidities({
      this.existIn, 
      this.comorbidity,});

  Comorbidities.fromJson(dynamic json) {
    existIn = json['existIn'];
    comorbidity = json['comorbidity'] != null ? Comorbidity.fromJson(json['comorbidity']) : null;
  }
  String? existIn;
  Comorbidity? comorbidity;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['existIn'] = existIn;
    if (comorbidity != null) {
      map['comorbidity'] = comorbidity?.toJson();
    }
    return map;
  }

}