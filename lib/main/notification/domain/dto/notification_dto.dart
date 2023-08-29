import 'package:cmed_user_app_flutter/base/base_dto.dart';

class NotificationDTO extends BaseDTO {
  String? title;
  String? description;
  String? type;
  int? publishedAt;
  UserStatistics? userStatistics;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? titleIconUrl;
  String? subTitle;
  String? bannerUrl;
  int? viewCount;
  int? clickCount;
  int? averageSpendTime;
  String? titleColor;
  String? subTitleColor;
  String? backgroundColor;
  String? redirectToPath;

  NotificationDTO(
      {this.title,
      this.description,
      this.type,
      this.publishedAt,
      this.userStatistics,
      this.id,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.titleIconUrl,
      this.subTitle,
      this.bannerUrl,
      this.viewCount,
      this.clickCount,
      this.averageSpendTime,
      this.titleColor,
      this.subTitleColor,
      this.redirectToPath,
      this.backgroundColor});

  NotificationDTO.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    type = json['type'];
    publishedAt = json['publishedAt'];
    userStatistics = json['userStatistics'] != null
        ? UserStatistics.fromJson(json['userStatistics'])
        : null;
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    titleIconUrl = json['title_icon_url'];
    subTitle = json['sub_title'];
    bannerUrl = json['banner_url'];
    viewCount = json['view_count'];
    clickCount = json['click_count'];
    averageSpendTime = json['average_spend_time'];
    titleColor = json['title_color'];
    subTitleColor = json['sub_title_color'];
    backgroundColor = json['background_color'];
    redirectToPath = json['redirectToPath'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    data['type'] = type;
    data['publishedAt'] = publishedAt;
    if (userStatistics != null) {
      data['userStatistics'] = userStatistics!.toJson();
    }
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['title_icon_url'] = titleIconUrl;
    data['sub_title'] = subTitle;
    data['banner_url'] = bannerUrl;
    data['view_count'] = viewCount;
    data['click_count'] = clickCount;
    data['average_spend_time'] = averageSpendTime;
    data['title_color'] = titleColor;
    data['sub_title_color'] = subTitleColor;
    data['background_color'] = backgroundColor;
    data['redirectToPath'] = redirectToPath;
    return data;
  }

  static List<NotificationDTO> listFromJson(list) =>
      List<NotificationDTO>.from(list.map((x) => NotificationDTO.fromJson(x)));
}

class UserStatistics {
  int? clickCount;
  bool? viewed;

  UserStatistics({this.clickCount, this.viewed});

  UserStatistics.fromJson(Map<String, dynamic> json) {
    clickCount = json['clickCount'];
    viewed = json['viewed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['clickCount'] = clickCount;
    data['viewed'] = viewed;
    return data;
  }
}

const NOTIFICATION_ID = "NOTIFICATION_ID";
const NOTIFICATION = "NOTIFICATION";
