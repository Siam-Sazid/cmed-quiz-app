import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/main/article/domain/dto/article_dto.dart';
import 'package:cmed_user_app_flutter/main/article/presentation/view/article_details_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/color_util.dart';

class ItemArticle extends BaseStatelessWidget {

  ArticleDTO item;

  ItemArticle(this.item);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0, horizontal: 2),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        shadowColor: CMEDColor.primaryColor,
        child: InkWell(
          splashColor: CMEDColor.accentBackgroundColor,
          onTap: () {
            Get.toNamed(ArticleDetailsPage.PATH,arguments: [item]);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 0.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 4,
                ),
                Image.asset(height: 64, item.localImage ?? ''),
                const SizedBox(
                  height: 8,
                ),
                Text(item.name ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      color: CMEDColor.blackColor,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(
                  height: 4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
