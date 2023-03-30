import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/cupertino.dart';

class CMEDTextUtils {
  static var header1TextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 16,
      fontWeight: FontWeight.w700);
  static var inputTextLabelStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w600,
  );
  static var measurementResultValueStyle = const TextStyle(color: CMEDColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w500);
  static var inputTextLabelStyleForProfileTitle = const TextStyle(
    color: CMEDColor.textFieldTextColor,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static var inputTextLabelStyleForProfileValue = const TextStyle(
    color: CMEDColor.textFieldTextColor,
    fontSize: 14,
  );
  static var labelTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w400);

  static var noDataTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 13,
      fontWeight: FontWeight.w400);

  static var extraSmallTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 9,
      fontWeight: FontWeight.w400);


  static var smallTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 10,
      fontWeight: FontWeight.w400);

  static var itemTitleTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 14,
      fontWeight: FontWeight.w700);

  static var listItemTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w600);

  static var itemSubtitleTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 12,
      fontWeight: FontWeight.w300);
  static var hintTextStyle = const TextStyle(
      color: CMEDColor.textFieldHintColor,
      fontSize: 12,
      fontWeight: FontWeight.w400);


  static var alertTitleTextStyle = const TextStyle(
      color: CMEDColor.blackColor,
      fontSize: 14,
      fontWeight: FontWeight.bold);

  static var listItemTitleTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 12,
      fontWeight: FontWeight.bold);

  static var listItemSubTitleTextStyle = const TextStyle(
      color: CMEDColor.textFieldTextColor,
      fontSize: 12,
      fontWeight: FontWeight.normal);

}
