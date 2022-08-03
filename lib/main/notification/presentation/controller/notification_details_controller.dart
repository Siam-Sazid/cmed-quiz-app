import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../prefkey/pref_key.dart';
import '../../data/i_notification_base_repository.dart';

class NotificationDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var notification = Object().obs;

  final INotificationBaseRepository repository;

  NotificationDetailsController({required this.repository});

  @override
  void onInit() {
    var notificationId = argumentData[0]['notificationId'];
    print(notificationId);
    super.onInit();
  }

  getNotification(int notificationId) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getNotificationUrl(notificationId, getStorage.read(PrefKey.keyAccessToken))).then((value) {
      isLoading.value = false;
      notification.value = value;
      debugPrint(value);
    });
  }
}
