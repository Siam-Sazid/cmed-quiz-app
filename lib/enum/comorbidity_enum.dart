enum ComorbidityEnum{
  DISABILITY("DISABILITY", "DISABILITY", 12),
  CANCER("CANCER", "CANCER", 9),
  STROKE("STROKE", "STROKE", 8),
  OBESITY("OBESITY", "OBESITY", 7),
  COPD("COPD", "COPD", 6),
  CKD("CKD", "CKD", 5),
  ASTHMA("ASTHMA", "ASTHMA", 4),
  CVD("CVD", "CVD", 3),
  DM("DM", "DM", 2),
  HTN("HTN", "HTN", 1);

  const ComorbidityEnum(this.labelEn, this.labelBn, this.value);

  final String labelEn;
  final String labelBn;
  final int value;
}