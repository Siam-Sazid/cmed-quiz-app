enum InjuryTypeEnum{
  PHYSICAL("PHYSICAL", "ফিজিক্যাল", 0),
  CHEMICAL("CHEMICAL", "কেমিক্যাল", 1);
  const InjuryTypeEnum(this.labelEn, this.labelBn, this.value);

  final String labelEn;
  final String labelBn;
  final int value;
}