import 'dart:convert';

import 'package:cmed_user_app_flutter/main/notification/data/i_notification_base_repository.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';

class NotificationListController extends IBaseController {
  var notificationList = [].obs;
  final INotificationBaseRepository repository;

  NotificationListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  getNotifications() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getNotificationListUrl(
            selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
            ApiConstant.DEFAULT_PAGE_NUMBER,
            ApiConstant.PAGE_SIZE))
        .then((value) {
      debugPrint("value:$value");
      isLoading.value = false;
      if (value != null) {
        var notifications = value as List<NotificationDTO>;
        notificationList.value = notifications;
        var unviewedNotifications = notifications.where((element) => element.userStatistics?.viewed == false);
        List<int?> unviewedNotificationIds = unviewedNotifications.map((e) => e.id).toList();
        updateViewStatus(unviewedNotificationIds);
      }
    });
  }

  updateViewStatus(unviewedNotificationIds) {
    repository.updateViewStatus(AllUrl.updateViewStatus(selectedUserDTO.value.loggedUserProfile?.userId ?? -1), {"pushNotificationId": jsonEncode(274)}).then((value) {
      debugPrint("value:$value");
    });
  }
}
