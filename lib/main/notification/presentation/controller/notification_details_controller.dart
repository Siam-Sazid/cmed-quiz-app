import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../utils/utils.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';
import '../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../useractivity/domain/dto/user_activity.dart';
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
    var duration = ((DateTime.now().millisecondsSinceEpoch - viewStartTime) / 1000).ceil();
    updateReadDuration(duration);
    notification.value = NotificationDTO();
    super.onClose();
  }

  @override
  void onReady() {
    var notificationId = argumentData[0][NOTIFICATION_ID];
    getNotification(notificationId);
    debugPrint("notificationId:$notificationId");
    sendUserActivity();
    super.onReady();
  }

  @override
  void onInit() {
    super.onInit();

  }

  getNotification(int notificationId) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveNotification(AllUrl.getNotificationUrl(notificationId, selectedUserDTO.value.loggedUserProfile?.userId ?? -1)).then((value) {
      isLoading.value = false;
      notification.value = value;
      viewStartTime = DateTime.now().millisecondsSinceEpoch;
      updateNotificationCounter();
    });
  }

  updateNotificationCounter() {
    if (notification.value.id == null || selectedUserDTO.value.loggedUserProfile?.userId == null) return;
    repository
        .updateNotificationCounter(AllUrl.updateNotificationCounter(notification.value.id ?? -1, selectedUserDTO.value.loggedUserProfile?.userId ?? -1, DateTime.now().millisecondsSinceEpoch))
        .then((value) {
    });
  }

  Future<bool> updateReadDuration(duration) async {
    if (notification.value.id == null || selectedUserDTO.value.loggedUserProfile?.userId == null) return true;
    await repository.updateReadDurationRemote(AllUrl.updateReadDuration(notification.value.id ?? -1, selectedUserDTO.value.loggedUserProfile?.userId ?? -1, duration)).then((value) {
    });
    return true;
  }

  sendUserActivity() {
    Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
      if (value != null) {
        Get.find<UserActivityRepository>().sendData(
            AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
            UserActivity(
                appUserId: loggedUserDTO?.id,
                memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
                companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
                isUsedApp: true,
                platform: Utils.getPlatformName()
            ).toJson()
        ),
      }
    });
  }
}
