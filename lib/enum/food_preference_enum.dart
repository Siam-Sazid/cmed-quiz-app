enum FoodPreferenceEnum{
  N_BY_A("N/A", "N/A", 0),
  VEGETARIAN("Vegetarian", "Vegetarian", 1),
  NON_VEGETARIAN("Non-vegetarian", "Non-vegetarian", 2),
  VEGAN("Vegan", "Vegan", 3);

  const FoodPreferenceEnum(this.labelEn, this.labelBn, this.value);

  final String labelEn;
  final String labelBn;
  final int value;


  static FoodPreferenceEnum getEnumByName(String? name) {
    for (FoodPreferenceEnum enm in FoodPreferenceEnum.values) {
      if (enm.name == name) {
          return enm;
      }
    }
    return FoodPreferenceEnum.N_BY_A;
  }

  static FoodPreferenceEnum getEnumByValue(int? value) {
    for (FoodPreferenceEnum enm in FoodPreferenceEnum.values) {
      if (enm.value == value) {
        return enm;
      }
    }
    return FoodPreferenceEnum.VEGAN;
  }

}

