import 'package:cmed_user_app_flutter/utils/ancor_utils.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:cmed_user_app_flutter/utils/url_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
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
              onClickAction: () => {
                debugPrint("Family member  from  Notification"),
              },
            ),
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Obx(() => (Stack(
                          children: [
                            Card(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Visibility(
                                    visible: controller.notification.value
                                            .bannerUrl?.isNotEmpty ==
                                        true,
                                    child: Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            child: Image.network(
                                                controller
                                                    .notification
                                                    .value
                                                    .bannerUrl ??
                                                '',))),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Visibility(
                                          visible: controller.notification.value
                                                  .titleIconUrl?.isNotEmpty ==
                                              true,
                                          child: Container(
                                              height: 48,
                                              width: 48,
                                              decoration: BoxDecoration(
                                                  color: CMEDColor
                                                      .accentBackgroundColor,
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              margin: const EdgeInsets.symmetric(
                                                  vertical: 4),
                                              child: Image.network(
                                                height: 24,
                                                controller.notification.value
                                                        .titleIconUrl ??
                                                    "",
                                                fit: BoxFit.cover,
                                              )),
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Padding(
                                                  padding:
                                                      const EdgeInsets.only(left: 8, right: 8),
                                                  child: Text(
                                                    controller.notification.value
                                                            .title ??
                                                        '',
                                                    style: CMEDTextUtils
                                                        .header1TextStyle,
                                                  )),
                                              Padding(
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 12),
                                                  child: Text(
                                                    controller.notification
                                                            .value.subTitle ??
                                                        '',
                                                    style: CMEDTextUtils
                                                        .itemSubtitleTextStyle,
                                                  )),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  Visibility(
                                    visible: controller.notification.value
                                            .description?.isNotEmpty ==
                                        true,
                                    child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12),
                                        child: Html(
                                          onLinkTap: (url, _, __) async {
                                            if (url != null) {
                                              UrlUtils.launchURL(url);
                                            }
                                          },
                                          data: Anchorify.anchorify(controller.notification.value
                                              .description ??
                                              ""),
                                        )),
                                  ),
                                  Visibility(
                                    visible: controller.notification.value.id !=
                                        null,
                                    child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8, horizontal: 12),
                                        child: Text(
                                          CustomDateUtils.format(
                                              controller.notification.value
                                                  .publishedAt,
                                              format: CustomDateUtils
                                                  .DD_MMM_YYYY_HH_MM_A),
                                          style: CMEDTextUtils.labelTextStyle,
                                        )),
                                  ),
                                ],
                              ),
                            ),
                            Visibility(
                                visible: controller.isLoading.value,
                                child: const Center(
                                    child: CircularProgressIndicator(color: CMEDColor.colorGreen,)))
                          ],
                        ))),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
