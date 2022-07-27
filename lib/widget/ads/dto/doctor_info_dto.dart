import 'package:cmed_user_app_flutter/base/base_dto.dart';

class DoctorInfoDTO extends BaseDTO{
  int? id;
  String? name;
  String? image;
  String? designation;
  String? experience;
  String? onlineConsultancy;
  String? serviceCharge;

  DoctorInfoDTO({this.id, this.name,this.image, this.designation,this.experience,this.onlineConsultancy,this.serviceCharge});

  DoctorInfoDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    designation = json['designation'];
    onlineConsultancy = json['onlineConsultancy'];
    serviceCharge = json['serviceCharge'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['designation'] = designation;
    data['onlineConsultancy'] = onlineConsultancy;
    data['serviceCharge'] = serviceCharge;
    return data;
  }

  static List<DoctorInfoDTO> listFromJson(list) =>
      List<DoctorInfoDTO>.from(list.map((x) => DoctorInfoDTO.fromJson(x)));
}