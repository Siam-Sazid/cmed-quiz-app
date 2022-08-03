import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../prefkey/pref_key.dart';

class NotificationListController extends IBaseController {
  var notificationList = [].obs;
  final IBaseRepository repository;

  NotificationListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getNotifications(0);
  }

  getNotifications(int userId) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getNotificationListUrl(userId, getStorage.read(PrefKey.keyAccessToken), 0, 10)).then((value) {
      isLoading.value = false;
      notificationList.value = value;
      debugPrint(value);
    });
  }
}
