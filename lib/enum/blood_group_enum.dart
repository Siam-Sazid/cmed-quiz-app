enum BloodGroupEnum{
  BG_O_POSITIVE(1, "O+", "ও+"),
  BG_O_NEGATIVE(2, "O-", "ও-"),
  BG_A_POSITIVE(3, "A+", "এ+"),
  BG_A_NEGATIVE(4, "A-", "এ-"),
  BG_B_POSITIVE(5, "B+", "বি+"),
  BG_B_NEGATIVE(6, "B-", "বি-"),
  BG_AB_POSITIVE(7, "AB+", "এবি+"),
  BG_AB_NEGATIVE(8, "AB-", "এবি-"),
  BG_UNKNOWN(9, "Unknown", "অজানা");

  const BloodGroupEnum( this.value,this.nameEn,this.nameBn);
  final int value;
  final String nameEn;
  final String nameBn;

}