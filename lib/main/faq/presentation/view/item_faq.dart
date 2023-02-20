import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/text_utils.dart';
import '../../../sidemenu/menu_dashboard_page.dart';
import '../../domain/dto/faq_dto.dart';

class ItemFaq extends StatelessWidget {
  FaqDTO item;
  Function? onClickAction;

  ItemFaq(this.item, {Key? key, this.onClickAction}) : super(key: key);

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
                  padding: const EdgeInsets.only(left: 12, top: 16, right: 2, bottom: 0),
                  child: Container(
                    height: 30,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(color: CMEDColor.primaryColor, borderRadius: BorderRadius.circular(12)),
                  )),
              Expanded(
                  child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text('${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ? item.questionEn : item.questionBn}',
                          style: CMEDTextUtils.itemTitleTextStyle),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 8),
                      child: Text(
                        '${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ? item.answerEn : item.answerBn}',
                        style: CMEDTextUtils.itemSubtitleTextStyle,
                        maxLines: 8,
                      ),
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
