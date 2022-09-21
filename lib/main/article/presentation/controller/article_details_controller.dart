import 'package:cmed_user_app_flutter/main/article/domain/dto/article_dto.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../base/base_controller.dart';

class ArticleDetailsController extends IBaseController{
  dynamic argumentData = Get.arguments;
  var article = ArticleDTO().obs;
  var loadingPercentage = 0.obs;
   WebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    article.value = argumentData[0];
  }
}