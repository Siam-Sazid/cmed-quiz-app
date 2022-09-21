import 'package:cmed_user_app_flutter/main/article/presentation/controller/article_details_controller.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';

class ArticleDetailsBinding extends BaseBinding {
  @override
  void dependencies() {
   Get.lazyPut(() => ArticleDetailsController());
  }

}