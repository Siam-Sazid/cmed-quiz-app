import 'dart:convert';

import 'package:cmed_user_app_flutter/basepaginationcontroller/base_pagination_controller.dart';
import 'package:cmed_user_app_flutter/main/notification/data/i_notification_base_repository.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';


class NotificationListController extends BasePaginationController {
  var notificationList = [].obs;
  var notificationListForPagination = [].obs;
  final INotificationBaseRepository repository;
  late int pageNo =0;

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
            ApiConstant.SMALL_PAGE_SIZE))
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

  @override
  scrollListener() {
    if(isLoadMore()){
      pageNo = pageNo +1;
      repository.receiveData(AllUrl.getNotificationListUrl(
          selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
          pageNo,
          ApiConstant.SMALL_PAGE_SIZE))
          .then((value) {
        debugPrint("value:$value");
        isLoading.value = false;
        if (value != null) {
          notificationListForPagination.clear();
          var notifications = value as List<NotificationDTO>;
          notificationListForPagination.value = notifications;
          notificationList.addAll(notificationListForPagination.value);
          var unviewedNotifications = notifications.where((element) => element.userStatistics?.viewed == false);
          List<int?> unviewedNotificationIds = unviewedNotifications.map((e) => e.id).toList();
          updateViewStatus(unviewedNotificationIds);
        }
      });

    }
  }

  updateViewStatus(unviewedNotificationIds) {
    var ids = unviewedNotificationIds as List<int?>;
    if(ids.isEmpty) {
      return;
    }
    var s = "";
    for(var id in ids){
      s += "&pushNotificationId=$id";
    }

    repository.updateViewStatus(AllUrl.updateViewStatus(selectedUserDTO.value.loggedUserProfile?.userId ?? -1, s)).then((value) {
      debugPrint("value:$value");
    });
  }
}
