enum DisabilityEnum{
  VISION("Vision", "দৃষ্টি প্রতিবন্ধী"),
  HEARING("Hearing", "শ্রবন প্রতিবন্ধী"),
  SPEECH("Speech", "বাক প্রতিবন্ধী"),
  PHYSICAL_DISABILITY("Physical Disability", "শারীরিক প্রতিবন্ধী"),
  MENTAL("Mental", "মানসিক প্রতিবন্ধী"),
  AUTISM("Autism", "অটিজম"),
  PARALYSIS("Paralysis", "প্যারালাইজড"),
  OTHER("Other", "অন্যান্য");

  const DisabilityEnum(this.labelEn, this.labelBn);

  final String labelEn;
  final String labelBn;
}