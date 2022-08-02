import 'package:cmed_user_app_flutter/main/payment/presentation/controller/payment_controller.dart';
import 'package:cmed_user_app_flutter/main/payment/presentation/view/item_payment.dart';
import 'package:cmed_user_app_flutter/utils/url_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';

class PaymentPage extends GetView<PaymentController> {
  static String PATH = '/payment_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Payment",
              LoggedUserDTO(),
              // onClickAction: () => {
              //   debugPrint("Screening Report"),
              // },
            ),
            const SizedBox(
              height: 8,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
              child: ItemPayment("Ekpay",
                "assets/images/payment/ic_ekpay.png",
                  onClickAction:()=>{
                UrlUtils.launchURL(UrlUtils.EKPAY_URL),
                  }
              ),
            ),
          ],
        ),
      ),
    );
  }
}
