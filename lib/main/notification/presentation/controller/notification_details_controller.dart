import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../data/i_notification_base_repository.dart';

class NotificationDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var notification = NotificationDTO(
      -1,
      'Notification Title',
      'Notification Subtitle',
      'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\',',
      'https://source.unsplash.com/user/c_v_r/1900x800',
      DateTime.now().millisecondsSinceEpoch).obs;

  final INotificationBaseRepository repository;

  NotificationDetailsController({required this.repository});

  @override
  void onInit() {
    var notificationId = argumentData[0]['notificationId'];
    print(notificationId);
    super.onInit();
  }
}
