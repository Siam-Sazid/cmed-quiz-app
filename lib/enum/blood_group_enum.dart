enum BloodGroupEnum{

  BG_A_POSITIVE(1, "A+", "এ+"),
  BG_A_NEGATIVE(2, "A-", "এ-"),
  BG_B_POSITIVE(3, "B+", "বি+"),
  BG_B_NEGATIVE(4, "B-", "বি-"),
  BG_AB_POSITIVE(5, "AB+", "এবি+"),
  BG_AB_NEGATIVE(6, "AB-", "এবি-"),
  BG_O_POSITIVE(7, "O+", "ও+"),
  BG_O_NEGATIVE(8, "O-", "ও-"),
  BG_UNKNOWN(9, "Unknown", "অজানা");

  const BloodGroupEnum( this.value,this.nameEn,this.nameBn);
  final int value;
  final String nameEn;
  final String nameBn;

}