class UserActivity {
  int? appUserId;
  List<int>? companyId;
  bool? isUsedApp;
  int? memberId;
  String? platform;
  String? uuid;

  UserActivity(
      {this.appUserId,
      this.companyId,
      this.isUsedApp,
      this.memberId,
      this.platform,
      this.uuid});

  UserActivity.fromJson(Map<String, dynamic> json) {
    appUserId = json['appUserId'];
    if (json['companyId'] != null) {
      companyId = json['companyId'].cast<int>();
    }
    isUsedApp = json['isUsedApp'];
    memberId = json['memberId'];
    platform = json['platform'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['appUserId'] = appUserId;
    data['companyId'] = companyId;
    data['isUsedApp'] = isUsedApp;
    data['memberId'] = memberId;
    data['platform'] = platform;
    data['uuid'] = uuid;
    return data;
  }
}
