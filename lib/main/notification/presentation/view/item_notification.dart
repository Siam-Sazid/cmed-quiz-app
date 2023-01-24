import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../domain/dto/notification_dto.dart';

class ItemNotification extends StatelessWidget {
  NotificationDTO item;
  Function? onClickAction;

  ItemNotification(this.item, {Key? key, this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      elevation: 2,
      child: InkWell(
        onTap: () => {
          if (onClickAction != null) {onClickAction!()},
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                visible: item.titleIconUrl?.isNotEmpty == true,
                child: Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                        color: CMEDColor.accentBackgroundColor,
                        borderRadius: BorderRadius.circular(8)),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Image.network(height: 24, item.titleIconUrl ?? "", fit: BoxFit.cover,)),
              ),
              Expanded(
                  child: Padding(
                padding:
                    const EdgeInsets.only(left: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(item.title ?? "",
                          style: CMEDTextUtils.itemTitleTextStyle),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        item.subTitle ?? "",
                        style: CMEDTextUtils.itemSubtitleTextStyle,
                        maxLines: 2,
                      ),
                    ),
                    const SizedBox(height: 8,),
                    Row(
                      children: [
                        Text(
                            CustomDateUtils.format(item.publishedAt,
                                format:
                                    CustomDateUtils.DD_MMM_YYYY_HH_MM_A),
                            style: CMEDTextUtils.itemSubtitleTextStyle),
                        const Spacer(),
                        Text('label_see_more'.tr,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: CMEDColor.primaryColor)),
                      ],
                    ),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getLeadingWidget() {
    return SizedBox(
      height: double.infinity,
      child: SvgPicture.asset(
          width: 48, "assets/images/healthrecord/ic_prescription_rx.svg"),
    );
  }
}
