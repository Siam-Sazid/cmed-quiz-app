import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../utils/color_util.dart';
import '../../utils/url_utils.dart';
import 'dto/cmed_add_dto.dart';

class ItemCmedVideoAds extends StatelessWidget {
  CmedAddDTO item;
  Function? onClickAction;

  ItemCmedVideoAds(this.item, {Key? key, this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
      child: Card(
        elevation: 2,
        child: InkWell(
          onTap: () => {
            if (onClickAction != null) {onClickAction!()},
            UrlUtils.launchURL(item.url?? '')
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: CMEDColor.cardBorderColor),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.network(item.getProfileImage()),
                      ),
                    ),
                  ),
                  SvgPicture.asset("assets/images/home/ic_play_circle.svg"),
                ],
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Text(
                      item.title ?? '',
                      style: CMEDTextUtils.itemTitleTextStyle,
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

