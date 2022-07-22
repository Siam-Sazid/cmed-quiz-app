
import '../../../../base/base_dto.dart';

class MeasurementDTO extends BaseDTO{
  int? id;
  String? type;
  String? name;
  String? status;
  int? date;
  String? value;
  String? unit;

  MeasurementDTO(this.id, this.type, this.name, this.status, this.date,
      this.value, this.unit);

  MeasurementDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    name = json['name'];
    status = json['status'];
    date = json['date'];
    value = json['value'];
    unit = json['unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['name'] = name;
    data['status'] = status;
    data['date'] = date;
    data['value'] = value;
    data['unit'] = unit;
    return data;
  }

  static List<MeasurementDTO> listFromJson(list) =>
      List<MeasurementDTO>.from(list.map((x) => MeasurementDTO.fromJson(x)));
}