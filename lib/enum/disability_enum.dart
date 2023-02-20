enum DisabilityEnum{
  VISION("Vision", "Vision", 0),
  HEARING("Hearing", "Hearing", 0),
  SPEECH("Speech", "Speech", 0),
  PHYSICAL_DISABILITY("Physical Disability", "Physical Disability", 0),
  MENTAL("Mental", "Mental", 0),
  AUTISM("Autism", "Autism", 0),
  PARALYSIS("Paralysis", "Paralysis", 0),
  OTHER("Other", "Other", 0);

  const DisabilityEnum(this.labelEn, this.labelBn, this.value);

  final String labelEn;
  final String labelBn;
  final int value;
}