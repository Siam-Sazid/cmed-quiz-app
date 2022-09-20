import 'package:package_info_plus/package_info_plus.dart';

class AppInfo {
  static Future<List<String>> getAppInfoList() async {
    List<String> appInfoList = [];
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String version = packageInfo.version;
      String code = packageInfo.buildNumber;
      appInfoList.add(version);
      appInfoList.add(code);
    } catch (e) {
      appInfoList.add("1.0.0");
      appInfoList.add('1');
    }
    return appInfoList;
  }

  static Future<String> getVersionNumber() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      return packageInfo.version;
    } catch (e) {
      return "1.0.0";
    }
  }

  static Future<String> getBuildNumberNumber() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      return packageInfo.buildNumber;
    } catch (e) {
      return "1";
    }
  }

  static Future<String> getVersionWithBuildNumber() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String version = packageInfo.version;
      String code = packageInfo.buildNumber;
      return "$version ($code)";
    } catch (e) {
      return "2.0.0 (2)";
    }
  }
}
