enum GenderEnum{
  MALE("m", "male",1),
  FEMALE("f", "female",2),
  OTHERS( "o", "others",3);
  const GenderEnum(this.gender,this.genderFull, this.value);
  final String gender;
  final String genderFull;
  final int value;
}