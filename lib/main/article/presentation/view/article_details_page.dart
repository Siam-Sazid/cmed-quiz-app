import 'package:cmed_user_app_flutter/main/article/presentation/controller/article_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../../widget/cmed_header_with_back_without_username.dart';

class ArticleDetailsPage extends GetView<ArticleDetailsController> {
  static String PATH = '/article_details_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              controller.article.value.name ?? 'Article',
            ),
            const SizedBox(
              height: 1,
            ),

               Expanded(
                child: Stack(
                  children: [
                   Obx(() =>  WebView(
                      initialUrl: controller.article.value.webUrl,
                      javascriptMode: JavascriptMode.unrestricted,
                      onWebViewCreated: (WebViewController webViewController) {
                        controller.webViewController = webViewController;
                      },
                      onPageFinished: (url) {
                        controller.isLoading.value = false;
                        controller.loadingPercentage.value = 100;
                      },
                      onPageStarted: (url) {
                        controller.isLoading.value = true;
                        controller.loadingPercentage.value = 0;
                      },
                      onProgress: (progress) {
                        debugPrint("progress:$progress");
                        controller.loadingPercentage.value = progress;
                      },
                    ),
                   ),
                    Obx(() => Visibility(
                      visible: controller.loadingPercentage.value <96,
                      child: LinearProgressIndicator(
                        value: controller.loadingPercentage / 100.0,
                      ),
                    ),
                    ),
                  ],
                ),
              ),

          ],
        ),
      ),
    );
  }
}
