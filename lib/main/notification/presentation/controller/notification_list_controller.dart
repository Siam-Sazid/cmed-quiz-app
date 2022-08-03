import 'package:cmed_user_app_flutter/base/base_response_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class NotificationListController extends IBaseController
    with StateMixin<List<Notification>> {
  var notificationList = [].obs;
  final IBaseRepository repository;

  NotificationListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getNotifications(0);
  }

  getNotifications(int userId) {
    change(state, status: RxStatus.loading());
    repository.receiveData(AllUrl.getNotificationListUrl(
        userId, 0, 10)).then((value) {
      var response = (value as Response<BaseResponseDTO<List<NotificationDTO>>>);
      if (response.isOk) {
        change(null, status: RxStatus.success());
      } else {
        change(null, status: RxStatus.error());
      }
      debugPrint(response.toString());
    });
    change(state, status: RxStatus.error("error"));
  }
}
