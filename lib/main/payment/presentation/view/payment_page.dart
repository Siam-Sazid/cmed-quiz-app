import 'package:cmed_user_app_flutter/main/payment/presentation/controller/payment_controller.dart';
import 'package:cmed_user_app_flutter/main/payment/presentation/view/item_payment.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/controller/susastho_seba_kendro_list_controller.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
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
              UserDTO(),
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
                "assets/images/home/ic_ekpay.svg",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
