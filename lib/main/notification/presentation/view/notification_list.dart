import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widget/cmed_header_with_back.dart';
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

            controller.obx(
                  (state)=>Text("state"),

              // here you can put your custom loading indicator, but
              // by default would be Center(child:CircularProgressIndicator())
              onLoading: const CircularProgressIndicator(),
              onEmpty: Text('No data found'),

              // here also you can set your own error widget, but by
              // default will be an Center(child:Text(error))
              onError: (error)=>Text(error ?? 'error'),
            ),
            // Obx(
            //   () => Expanded(
            //     child: ListView.builder(
            //       itemCount: controller.notificationList.length,
            //       itemBuilder: (BuildContext context, int index) {
            //         return ItemNotification(
            //           controller.notificationList[index],
            //           onClickAction: () => {
            //             Get.toNamed(NotificationDetails.PATH, arguments: [
            //               {
            //                 "notificationId":
            //                     controller.notificationList[index].id
            //               }
            //             ])
            //           },
            //         );
            //       },
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
