import 'package:cmed_user_app_flutter/main/article/presentation/controller/article_list_controller.dart';
import 'package:cmed_user_app_flutter/main/article/presentation/view/item_article.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../widget/no_data_available.dart';

class ArticleListPage extends GetView<ArticleListController> {
  static String PATH = '/article_list_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              'label_article'.tr,
            ),
            const SizedBox(
              height: 8,
            ),
            Obx(
                  () => Visibility(
                visible: controller.isLoading.value ||  controller.list.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Obx((){
                          return GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                            ),
                            itemCount: controller.list.length,
                            itemBuilder: (BuildContext context, int index) {
                              return ItemArticle(
                                controller.list[index],
                              );
                            },
                          );
                        }
                        ),

                      ),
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
                visible: !controller.isLoading.value  && controller.list.isEmpty,
                child: const SizedBox(
                  height: 8.0,
                ))),
            Obx(() => Visibility(
                visible: !controller.isLoading.value && controller.list.isEmpty,
                child: NoDataView(
                  message: 'label_no_article_available'.tr,
                ))),
          ],
        ),
      ),
    );
  }
}