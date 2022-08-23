import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../prefkey/pref_key.dart';
import '../../data/i_notification_base_repository.dart';

class NotificationDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var notification = NotificationDTO().obs;

  final INotificationBaseRepository repository;

  NotificationDetailsController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    var notificationId = argumentData[0][NOTIFICATION_ID];
    getNotification(notificationId);
    print(notificationId);
  }

  getNotification(int notificationId) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveNotification(AllUrl.getNotificationUrl(notificationId, selectedUserDTO?.loggedUserProfile?.userId ?? 0)).then((value) {
      isLoading.value = false;
      notification.value = value;
      debugPrint(value);
    });
  }
}
