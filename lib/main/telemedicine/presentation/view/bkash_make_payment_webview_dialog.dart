import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../enum/status_code_enum.dart';
import '../../domain/dto/bkash_payment_complete_response_dto.dart';

class BkashMakePaymentWebviewDialog extends ModalRoute<void> {
  String webUrl;
  Function onComplete = () {};
  BkashMakePaymentWebviewDialog({Key? key, required this.webUrl, required this.onComplete});

  @override
  Duration get transitionDuration => const Duration(milliseconds: 200);

  @override
  bool get opaque => false;

  @override
  bool get barrierDismissible => false;

  @override
  Color get barrierColor => Colors.black.withOpacity(0.5);

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    return FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: animation,
        child: child,
      ),
    );
  }

  @override
  Widget buildPage(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
    ) {
    // This makes sure that text and other content follows the material style
    return Material(
      type: MaterialType.transparency,
      child: BkashWebViewContent(webUrl: webUrl, onComplete: onComplete,),
    );
  }
}


class BkashWebViewContent extends StatefulWidget {
  final String webUrl;
  final Function onComplete;
  BkashWebViewContent({Key? key, required this.webUrl, required this.onComplete});

  @override
  State<BkashWebViewContent> createState() => _BkashWebViewContentState();
}

class _BkashWebViewContentState extends State<BkashWebViewContent> {
  bool isProcessing = true;
  WebViewController? webViewController;
  final _key = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            WebView(
              key: _key,
              initialUrl: widget.webUrl,
              javascriptMode: JavascriptMode.unrestricted,
              onWebViewCreated: (controller) {
                webViewController = controller;
                setState(() {
                  isProcessing = true;
                });
              },
              gestureNavigationEnabled: true,
              onPageFinished: (_) {
                setState(() {
                  isProcessing = false;
                });

                if(webViewController != null) {
                  webViewController!.runJavascriptReturningResult("document.documentElement.innerHTML").then((value) async {
                    if(value.contains("cmedStatusCode")){
                      var webContent = value.replaceAll("\\", "");
                      var splitByCurlyFirstBracket = webContent.split("{");
                      var splitByCurlySecondBracket = splitByCurlyFirstBracket[1].split("}");

                      var jsonContent = jsonDecode("{${splitByCurlySecondBracket[0]}}");
                      var responseDto = BkashPaymentCompleteResponseDto.fromJson(jsonContent);

                      print('Response From Bkash:');
                      Logger().e(jsonContent);
                      
                      Navigator.pop(context); //cancel webview activity dialog
                      widget.onComplete(responseDto);
                    } else if(value.contains("invalid with paymentID")) {
                      var responseDto = BkashPaymentCompleteResponseDto(statusCode: PaymentStatusEnum.PAYMENT_CANCELLED.code, statusMessage : "Payment cancelled at the user end");

                      print('Response From Bkash:');
                      Logger().e(value);

                      Navigator.pop(context); //cancel webview activity dialog
                      widget.onComplete(responseDto);
                    }
                  });
                }
              },
            ),
            isProcessing ? const Center(child: CircularProgressIndicator()): Stack(),
          ],
        ),
      ),
    );
  }
}
