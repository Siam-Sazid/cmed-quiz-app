class Utils{
  static const int DEFAULT_OCCUPATION_VALUE = 65;
  static const int DEFAULT_EDUCATION_QUALIFICATION_VALUE = 17;
  static const  double DEFAULT_PROFILE_IMAGE_SIZE = 60;
  static const  double DEFAULT_PROFILE_IMAGE_SIZE_LARGE = 90;
  static const double DEFAULT_PROFILE_IMAGE_SIZE_SMALL = 40;

static double getInchFromCentimeter(double? centimeter){
  if(centimeter == null)return  0;
  return (0.3937 * centimeter).remainder(12);
}
  static int getFeetFromCentimeter(double? centimeter){
    if(centimeter == null)return  0;
    return (0.0328 * centimeter).toInt();
  }
}