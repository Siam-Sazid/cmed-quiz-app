enum DesignationEnum {
  GENERAL_PHYSICIAN(1, "General Physician", "General Physician"),
  DERMATOLOGIST(2, "Dermatologist", "Dermatologist"),
  GYNECOLOGIST(3, "Gynecologist", "Gynecologist"),
  DENTIST(4, "Dentist", "Dentist"),
  OTHER(5, "Other", "Other");

  const DesignationEnum(this.value, this.nameEn, this.nameBn);

  final int value;
  final String nameEn;
  final String nameBn;

  static String getEnumValueByName(String? name) {
    if (name == null) return 'N/A';
    for (DesignationEnum e in DesignationEnum.values) {
      if (e.name == name) {
        return e.nameEn;
      }
    }
    return 'N/A';
  }
}
