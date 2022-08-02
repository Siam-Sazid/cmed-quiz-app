import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/notification_details_controller.dart';

class NotificationDetails extends GetView<NotificationDetailsController> {
  static String PATH = '/notification_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Notification",
              LoggedUserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Notification"),
              },
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Expanded(
                child: Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                          padding: const EdgeInsets.all(8),
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.network(controller.notification.value.imageUrl ?? ''))),
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          child: Text(controller.notification.value.title ?? '', style: CMEDTextUtils.header1TextStyle,)),
                      Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(controller.notification.value.description ?? '', style: CMEDTextUtils.labelTextStyle,)),
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          child: Text('${controller.notification.value.date}', style: CMEDTextUtils.labelTextStyle,)),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
