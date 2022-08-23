import 'package:cmed_user_app_flutter/base/base_response_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/get_notification_response_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class NotificationListController extends IBaseController {
  var notificationList = [].obs;
  final IBaseRepository repository;

  NotificationListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getNotifications();
  }

  getNotifications() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getNotificationListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE))
        .then((value) {
      debugPrint("value:$value");
      isLoading.value = false;
      if (value != null) {
        notificationList.value = value;
      }
    });
  }
}
