import 'dart:collection';
import 'dart:io';

import 'package:cmed_user_app_flutter/enum/platform_name_enum.dart';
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

  static String? getDigitBanglaFromEnglish(String? number) {
    var englishToBanglaDigitsMap = HashMap<String, String>();
    englishToBanglaDigitsMap["0"] = "০";
    englishToBanglaDigitsMap["1"] = "১";
    englishToBanglaDigitsMap["2"] = "২";
    englishToBanglaDigitsMap["3"] = "৩";
    englishToBanglaDigitsMap["4"] = "৪";
    englishToBanglaDigitsMap["5"] = "৫";
    englishToBanglaDigitsMap["6"] = "৬";
    englishToBanglaDigitsMap["7"] = "৭";
    englishToBanglaDigitsMap["8"] = "৮";
    englishToBanglaDigitsMap["9"] = "৯";

    if (number == null || number.isEmpty || number == "null") {
      return number;
    }
    var builder = "";
    try {
      for (var i = 0; i < number.length; i++) {
        if (englishToBanglaDigitsMap.containsKey(number[i].toString())) {
          builder += englishToBanglaDigitsMap[number[i].toString()].toString();
        } else {
          builder += number[i];
        }
      }
    } catch (e) {
    return null;
    }
    return builder.toString();
  }

  static String? getPlatformName() {
    if(Platform.isAndroid) {
      return PlatformNameEnum.ANDROID.name;
    } else if(Platform.isIOS) {
      return PlatformNameEnum.IOS.name;
    } else {
      return null;
    }
  }


static double getInchFromCentimeter(double? centimeter){
  if(centimeter == null)return  0;
  return (centimeter/2.54).remainder(12);
}
  static int getFeetFromCentimeter(double? centimeter){
    if(centimeter == null)return  0;
    return (centimeter~/30.48);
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