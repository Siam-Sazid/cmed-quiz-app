import 'package:cmed_user_app_flutter/main/article/presentation/controller/article_list_controller.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';

class ArticleListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut(() => ArticleListController());
  }

}