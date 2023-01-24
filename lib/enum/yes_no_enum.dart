enum YesNoEnum{
  NO("No", "না", 0),
  YES("Yes", "হ্যাঁ", 1);

  const YesNoEnum(this.labelEn, this.labelBn, this.value);

  final String labelEn;
  final String labelBn;
  final int value;


}