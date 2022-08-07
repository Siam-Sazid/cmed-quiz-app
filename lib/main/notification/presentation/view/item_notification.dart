import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../domain/dto/notification_dto.dart';

class ItemNotification extends StatelessWidget {
  NotificationDTO item;
  Function? onClickAction;

  ItemNotification(this.item, {Key? key, this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: () => {
            if (onClickAction != null) {onClickAction!()},
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                  padding: const EdgeInsets.all(12),
                  child: SvgPicture.asset(
                      width: 48,
                      "assets/images/healthrecord/ic_lab_report.svg")),
              Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text('${item.title}',
                              style: CMEDTextUtils.itemTitleTextStyle),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Text(
                            '${item.subTitle}',
                            style: CMEDTextUtils.itemSubtitleTextStyle,
                            maxLines: 3,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2, horizontal: 8),
                          child: Row(
                            children: [
                              Text('${item.publishedAt}',
                                  style: CMEDTextUtils.itemSubtitleTextStyle),
                              const Spacer(),
                              const Text('See More',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: CMEDColor.primaryColor)),
                            ],
                          )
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
