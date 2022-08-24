import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';

enum GenderEnum{

  MALE("m", "Male",1,"পুরুষ"),
  FEMALE("f", "Female",2,"মহিলা"),
  OTHERS( "o", "Others",3,"অন্যান্য");

  const GenderEnum(this.gender,this.genderFull, this.value,this.genderFullBn);
  final String gender;
  final String genderFull;
  final int value;
  final String? genderFullBn;
}