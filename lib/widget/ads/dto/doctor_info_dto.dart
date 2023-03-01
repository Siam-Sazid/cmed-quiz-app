import 'package:cmed_user_app_flutter/base/base_dto.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:flutter/material.dart';

class DoctorInfoDTO extends BaseDTO{
  int? id;
  String? name;
  String? degree = "Doctor degree";
  String? training;
  String? image;
  String? designation;
  String? institutionName;
  int? careerStartDate;
  String? bmdcNo;
  String? experience;
  String? onlineConsultancy;
  String? serviceCharge;

  DoctorInfoDTO({this.id, this.name,this.training,this.institutionName,this.careerStartDate,
    this.bmdcNo,
    this.image, this.designation,this.experience,this.onlineConsultancy,this.serviceCharge});

  DoctorInfoDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    degree = json['degree'];
    training = json['training'];
    image = json['profile_image'];
    designation = json['designation'];
    institutionName = json['institution_name'];
    careerStartDate = json['career_start_date'];
    bmdcNo = json['bmdc_no'];
    onlineConsultancy = json['onlineConsultancy'];
    serviceCharge = json['serviceCharge'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['degree'] = degree;
    data['training'] = training;
    data['profile_image'] = image;
    data['designation'] = designation;
    data['institution_name'] = institutionName;
    data['career_start_date'] = careerStartDate;
    data['bmdc_no'] = bmdcNo;
    data['onlineConsultancy'] = onlineConsultancy;
    data['serviceCharge'] = serviceCharge;
    return data;
  }


  String getProfileImage(){
    debugPrint("image:$image");
    return image ??'';
  }
  static List<DoctorInfoDTO> listFromJson(list) =>List<DoctorInfoDTO>.from(list.map((x) => DoctorInfoDTO.fromJson(x)));
}