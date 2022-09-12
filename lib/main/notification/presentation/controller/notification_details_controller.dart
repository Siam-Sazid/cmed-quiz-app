import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../data/i_notification_base_repository.dart';

class NotificationDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var notification = NotificationDTO().obs;
  var viewStartTime;

  final INotificationBaseRepository repository;

  NotificationDetailsController({required this.repository});

  @override
  void onClose() {
    // var clickCount = notification.value.userStatistics?.clickCount
    // if (clickCount != null && clickCount == 0L)
    var duration = ((DateTime.now().millisecondsSinceEpoch - viewStartTime)/1000).ceil();
    updateReadDuration(duration);
    super.onClose();
  }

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
    repository
        .receiveNotification(AllUrl.getNotificationUrl(
            notificationId, selectedUserDTO.value.loggedUserProfile?.userId ?? -1))
        .then((value) {
      isLoading.value = false;
      notification.value = value;
      viewStartTime = DateTime.now().millisecondsSinceEpoch;
      updateNotificationCounter();
      debugPrint(value);
    });
  }

  updateNotificationCounter() {
    if (notification.value.id == null ||
        selectedUserDTO.value.loggedUserProfile?.userId == null) return;
    repository
        .updateNotificationCounter(AllUrl.updateNotificationCounter(
            notification.value.id ?? -1,
            selectedUserDTO.value.loggedUserProfile?.userId ?? -1,
            DateTime.now().millisecondsSinceEpoch))
        .then((value) {
      debugPrint(value);
    });
  }

  Future<bool> updateReadDuration(duration) async {
    if (notification.value.id == null ||
        selectedUserDTO.value.loggedUserProfile?.userId == null) return true;
    await repository
        .updateReadDurationRemote(AllUrl.updateReadDuration(
            notification.value.id ?? -1,
            selectedUserDTO.value.loggedUserProfile?.userId ?? -1,
            duration))
        .then((value) {
      debugPrint(value);
    });
    return true;
  }
}
