import 'package:url_launcher/url_launcher.dart';

class Utils{
  static const int DEFAULT_OCCUPATION_VALUE = 65;
  static const int DEFAULT_EDUCATION_QUALIFICATION_VALUE = 17;
  static const  double DEFAULT_PROFILE_IMAGE_SIZE = 60;
  static const  double DEFAULT_PROFILE_IMAGE_SIZE_LARGE = 90;
  static const double DEFAULT_PROFILE_IMAGE_SIZE_SMALL = 40;

  static const String CMED_PHONE_NUMBER = "+8801742925686";
  static const String CMED_LATITUDE = "23.778878";
  static const String CMED_LONGITUDE = "90.394345";
  static const String CONFLICT = "Conflict";

static double getInchFromCentimeter(double? centimeter){
  if(centimeter == null)return  0;
  return (0.3937 * centimeter).remainder(12);
}
  static int getFeetFromCentimeter(double? centimeter){
    if(centimeter == null)return  0;
    return (0.0328 * centimeter).toInt();
  }

 static  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launch(launchUri.toString());
  }
  static double getKgFromLb(double? lb){
    if(lb == null)return  0;
    return lb / 2.205;
  }
}

extension IterableExtension<T> on Iterable<T> {
  Iterable<T> distinctBy(Object Function(T e) getCompareValue) {
    var result = <T>[];
    for (var element in this) {
      if (!result.any((x) => getCompareValue(x) == getCompareValue(element))) {
        result.add(element);
      }
    }
    return result;
  }
}