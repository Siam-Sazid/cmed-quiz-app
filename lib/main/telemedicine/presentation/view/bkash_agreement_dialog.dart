import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

import '../../../../utils/color_util.dart';

class BkashAgreementDialog extends ModalRoute<void> {
  Function onPositiveAgreeClick;
  Function onNegativeAgreeClick;
  BkashAgreementDialog({Key? key, required this.onPositiveAgreeClick, required this.onNegativeAgreeClick});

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
  Widget buildPage(
      BuildContext context,
      Animation<double> animation,
      Animation<double> secondaryAnimation,
    ) {
    // This makes sure that text and other content follows the material style
    return Material(
      type: MaterialType.transparency,
      child: BkashAgreementDialogContent(onPositiveAgreeClick: onPositiveAgreeClick, onNegativeAgreeClick: onNegativeAgreeClick,),
    );
  }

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
}

class BkashAgreementDialogContent extends StatefulWidget {
  Function onPositiveAgreeClick;
  Function onNegativeAgreeClick;
  BkashAgreementDialogContent({Key? key, required this.onPositiveAgreeClick, required this.onNegativeAgreeClick});

  @override
  State<BkashAgreementDialogContent> createState() => _BkashAgreementDialogContentState();
}

class _BkashAgreementDialogContentState extends State<BkashAgreementDialogContent> {
  var isProcessing = false;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        widget.onNegativeAgreeClick();
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(
            color: Colors.black,
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(36, 36, 36, 12),
                  child: Image.asset('assets/images/payment/bkash_payment_logo.png'),
                ),
                Container(height: 5, width: double.infinity, color: Colors.pink,),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('desc_warning_bkash'.tr),
                ),
                Row(
                  children: [
                    Flexible(
                      flex: 1,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          primary: Colors.grey.shade400,
                          minimumSize: const Size.fromHeight(36), // NEW
                        ),
                        onPressed: () => {
                          if(!isProcessing) {
                            widget.onNegativeAgreeClick(),
                          }
                        },
                        child: const Text('Close', style: TextStyle(color: Colors.white),),
                      ),
                    ),
                    const SizedBox(width: 4,),
                    Flexible(
                      flex: 1,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          primary:  Colors.grey.shade400,
                          minimumSize: const Size.fromHeight(36), // NEW
                        ),
                        onPressed: () {
                          if(!isProcessing) {
                            widget.onPositiveAgreeClick();
                            setState(() {
                              isProcessing = true;
                            });
                          }
                        },
                        child: const Text('I agree', style: TextStyle(color: Colors.black),),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 24,),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.call, color: Colors.pink, size: 16,),
                    Text('helpline_bkash'.tr, style: const TextStyle(color: Colors.pink)),
                  ],
                ),
                const SizedBox(height: 8,),
                const Center(
                  child: Text('©2022 All rights reserved to bKash'),
                ),
                const SizedBox(height: 32,),
                isProcessing ? const CircularProgressIndicator(color: CMEDColor.colorGreen,): const SizedBox()
              ],
            ),
          ),
        ),
      ),
    );;
  }
}

