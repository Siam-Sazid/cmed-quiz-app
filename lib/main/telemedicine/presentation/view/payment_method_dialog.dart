import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../home/presentation/controller/home_controller.dart';
import '../../domain/dto/AgentDetailsDto.dart';
class PaymentMethodDialogView extends GetView<HomeController> {
  Function? onPaymentComplete;
  PaymentMethodDialogView({Key? key, this.onPaymentComplete});

  @override
  Widget build(BuildContext context) {
    return Obx(()=>Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
              RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                  children: [
                    TextSpan(text: 'label_user_name_colon'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const TextSpan(text: ' world!'),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 16, color: Colors.black),
                  children: [
                    TextSpan(text: 'label_telemedicine_charge_colon'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const TextSpan(text: ' world!'),
                  ],
                ),
              ),
              const SizedBox(height: 16,),
              Text("${'label_nb'.tr} 10 ${'label_taka_will_be_deducted'.tr}", style: const TextStyle(color: Colors.red, fontSize: 14, fontWeight: FontWeight.w700)),
            ],),
          )
        ),
      Card(child: Column(children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 32),
          child: Center(child: Text('label_payment_method'.tr, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w700))),
        ),
        if(controller.agentDetailsDto.value.agreementId?.isNotEmpty ?? false)
        ListTile(
          leading: Image.asset('assets/images/payment/bkash.png'),
          title: Text(
            'label_bkash'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          subtitle: Text("${controller.agentDetailsDto.value.agreementPhoneNumber!.substring(0,3)}*****${controller.agentDetailsDto.value.agreementPhoneNumber!.substring(controller.agentDetailsDto.value.agreementPhoneNumber!.length-3)}"),
          trailing: Wrap(
            children: [
              //edit
              if(!controller.isEditBkashAgreement.value && !controller.isPaymentProcessing.value)
              IconButton(
                  onPressed:() {
                    controller.isEditBkashAgreement.value = true;
                  },
                  icon: const Icon(Icons.edit_square, color: Colors.blue,)
              ),

              //delete and loading
              if(controller.isEditBkashAgreement.value && !controller.isPaymentProcessing.value)
              IconButton(
                  onPressed:() {
                    controller.cancelBkashAgreement();
                  },
                  icon: const Icon(Icons.delete_forever, color: Colors.red,)
              )
              else if(controller.isPaymentProcessing.value)
              IconButton(
                onPressed: (){},
                icon: const SizedBox(
                  height: 16.0,
                  width: 16.0,
                  child: CircularProgressIndicator(),
                ),
              ),

              //cancel
              if(controller.isEditBkashAgreement.value && !controller.isPaymentProcessing.value)
              IconButton(
                  onPressed:() {
                    controller.isEditBkashAgreement.value = false;
                  },
                  icon: const Icon(Icons.close)
              )
            ],
          ),
          onTap: () {
            if(!controller.isPaymentProcessing.value) {
              if(controller.agentDetailsDto.value.agreementId?.isNotEmpty ?? false) {
                controller.makeBkashPaymentAndCallDoctor();
              }
            }
          },
        )
        else
        ListTile(
          leading: Image.asset('assets/images/payment/bkash.png'),
          title: Text(
            'label_add_bkash'.tr,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          ),
          onTap: () {
            Get.back(); //remove current dialog
            controller.setBkashPaymentAgreement();
          },
        ),
        const SizedBox(height: 12,),
      ],),),
      const SizedBox(height: 16,),
      Row(
        children: [
          Expanded(
            child: CMEDWhiteElevatedButton(buttonBgColor: Colors.red,'label_cancel'.tr, () => {
              if(!controller.isPaymentProcessing.value) {
                Get.back()
              }
            },
              buttonTextColor: Colors.white,
            ),
          ),
          const SizedBox(width: 12,),
          Expanded(
            child: CMEDWhiteElevatedButton('label_proceed'.tr, () => {
              if(!controller.isPaymentProcessing.value) {
                if(controller.agentDetailsDto.value.agreementId?.isNotEmpty ?? false) {
                  controller.makeBkashPaymentAndCallDoctor(),
                }
              }
            }),
          ),
        ],
      ),
      const SizedBox(height: 8,),
    ]));
  }
}