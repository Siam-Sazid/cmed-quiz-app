import '../../../../base/base_dto.dart';

class ResultDTO extends BaseDTO {
  double? value;
  String? status;
  String? severity;
  String? remarks;
  String? suggestion;
  String? suggestionBn;
  String? engAdvice;
  String? bnAdvice;
  String? colorCode;
  String? statusBn;


  ResultDTO(
      this.value,
      this.status,
      this.severity,
      this.remarks,
      this.suggestion,
      this.suggestionBn,
      this.engAdvice,
      this.bnAdvice,
      this.colorCode,
      this.statusBn);

  ResultDTO.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    status = json['status'];
    severity = json['severity'];
    remarks = json['remarks'];
    suggestion = json['suggestion'];
    suggestionBn = json['suggestion_bn'];
    engAdvice = json['eng_advice'];
    bnAdvice = json['bn_advice'];
    colorCode = json['color_code'];
    statusBn = json['status_bn'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['value'] = value;
    data['status'] = status;
    data['severity'] = severity;
    data['remarks'] = remarks;
    data['suggestion'] = suggestion;
    data['suggestion_bn'] = suggestionBn;
    data['eng_advice'] = engAdvice;
    data['bn_advice'] = bnAdvice;
    data['color_code'] = colorCode;
    data['status_bn'] = statusBn;
    return data;
  }

  static List<ResultDTO> listFromJson(list) =>
      List<ResultDTO>.from(list.map((x) => ResultDTO.fromJson(x)));
}