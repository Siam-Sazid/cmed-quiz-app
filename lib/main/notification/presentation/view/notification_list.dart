import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/no_data_available.dart';
import '../../domain/dto/notification_dto.dart';
import '../controller/notification_list_controller.dart';
import 'item_notification.dart';
import 'notification_details.dart';

class NotificationList extends GetView<NotificationListController> {
  static String PATH = '/notification_list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_notifications'.tr,
              onClickAction: () => {
                debugPrint("Family member  from  Notification"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Obx(
              () => Visibility(
                visible: controller.isLoading.value ||  controller.notificationList.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      Obx(() {
                        return ListView.builder(
                          itemCount: controller.notificationList.length,
                          controller: controller.scrollController,
                          itemBuilder: (BuildContext context, int index) {
                            return ItemNotification(
                              controller.notificationList[index],
                              onClickAction: () =>
                              {
                                Get.toNamed(
                                    NotificationDetails.PATH, arguments: [
                                  {
                                    NOTIFICATION_ID:
                                    controller.notificationList[index].id
                                  }
                                ])
                              },
                            );
                          },
                        );
                      }),
                      Visibility(
                          visible: controller.isLoading.value,
                          child:
                          const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))),
                    ],
                  ),
                ),
              ),
            ),
            Obx(() => Visibility(
                visible: !controller.isLoading.value  && controller.notificationList.isEmpty,
                child: const SizedBox(
                  height: 8.0,
                ))),
            Obx(() => Visibility(
                visible: !controller.isLoading.value && controller.notificationList.isEmpty,
                child: NoDataView(
                  message: 'message_no_notification'.tr,
                ))),
          ],
        ),
      ),
    );
  }
}
