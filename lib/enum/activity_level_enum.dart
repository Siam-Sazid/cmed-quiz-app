enum ActivityLevelEnum{
  N_BY_A("N/A", "N/A", 0),
  VERY_HIGH("Very High", "Very High", 1),
  HIGH("High", "High", 2),
  NORMAL("Normal", "Normal", 3),
  LOW("low", "low", 4);

  const ActivityLevelEnum(this.labelEn, this.labelBn, this.value);

  final String labelEn;
  final String labelBn;
  final int value;


  static ActivityLevelEnum getEnumByName(String? name) {
    for (ActivityLevelEnum enm in ActivityLevelEnum.values) {
      if (enm.name == name) {
          return enm;
      }
    }
    return ActivityLevelEnum.N_BY_A;
  }

  static ActivityLevelEnum getEnumByValue(int? value) {
    for (ActivityLevelEnum enm in ActivityLevelEnum.values) {
      if (enm.value == value) {
        return enm;
      }
    }
    return ActivityLevelEnum.LOW;
  }
}

