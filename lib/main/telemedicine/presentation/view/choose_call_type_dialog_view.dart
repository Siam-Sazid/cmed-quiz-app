import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../prefkey/pref_key.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_checkbox.dart';
import '../../../../widget/cmed_primary_elevated_button.dart';
import '../../../home/presentation/controller/home_controller.dart';
import '../../../sidemenu/menu_dashboard_page.dart';

class ChooseCallTypeDialogView extends GetView<HomeController> {
  final Function onPositiveButtonClick;
  ChooseCallTypeDialogView({Key? key, required this.onPositiveButtonClick}){
    if(getStorage.read(PrefKey.keyIsRememberCallType)??false) {
      controller.isSelectedCallTypeAudio.value = getStorage.read(PrefKey.keyIsCallTypeAudio);
    } else {
      controller.isSelectedCallTypeAudio.value = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(()=>Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment:MainAxisAlignment.spaceAround, children: [
        InkWell(
          onTap: ()=> {
            controller.isSelectedCallTypeAudio.value = false,
            getStorage.write(PrefKey.keyIsCallTypeAudio, false),
          },
          child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all( Radius.circular(10)),
                side: BorderSide(
                  width: 3,
                  color: controller.isSelectedCallTypeAudio.value == false ?  CMEDColor.primaryColor: Colors.transparent,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SvgPicture.asset('assets/images/icon_video_call.svg', width: 65,),
                    Text('label_video'.tr, style:  CMEDTextUtils.header1TextStyle,),
                  ],
                ),
              ),
          ),
        ),
        InkWell(
          onTap: ()=>{
            controller.isSelectedCallTypeAudio.value = true,
            getStorage.write(PrefKey.keyIsCallTypeAudio, true),
          },
          child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all( Radius.circular(10)),
                side: BorderSide(
                  width: 3,
                  color: controller.isSelectedCallTypeAudio.value == true? CMEDColor.primaryColor: Colors.transparent,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SvgPicture.asset('assets/images/icon_audio_call.svg', width: 65,),
                    Text('label_audio'.tr, style:  CMEDTextUtils.header1TextStyle,),
                  ],
                ),
              )
          ),
        )
      ]),
      const SizedBox(
        height: 16,
      ),

      Visibility(
        visible: !controller.isTelemedicineServiceFree.value,
        child: Row(mainAxisAlignment:MainAxisAlignment.spaceAround, children: [
          Text('${controller.currentSelectedUser.value.loggedUserProfile!.videoServiceRate??""} BDT', style: TextStyle(
              color: controller.isSelectedCallTypeAudio.value == false? Colors.red: CMEDColor.textFieldTextColor,
              fontSize: 16,
              fontWeight: FontWeight.w700)),
          Text('${controller.currentSelectedUser.value.loggedUserProfile!.audioServiceRate??""} BDT', style:TextStyle(
              color: controller.isSelectedCallTypeAudio.value == true ? Colors.red: CMEDColor.textFieldTextColor,
              fontSize: 16,
              fontWeight: FontWeight.w700))
        ]),
      ),
      const SizedBox(
        height: 16,
      ),
      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text('label_rmember_my_choice'.tr, style: CMEDTextUtils.header1TextStyle),
        ),
        CMEDCheckbox(getStorage.read(PrefKey.keyIsRememberCallType)??false, onChecked: (data){
          if(data is bool){
            getStorage.write(PrefKey.keyIsRememberCallType,data);
            getStorage.write(PrefKey.keyIsCallTypeAudio,controller.isSelectedCallTypeAudio.value);
          }
        },),
      ]),
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: CMEDPrimaryElevatedButton(
              'label_cancel'.tr, () => {
                Get.back(),
              },
              buttonBgColor: Colors.red,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              height: 42,
            ),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: CMEDPrimaryElevatedButton(
              'label_proceed'.tr, () => {
                if(controller.isSelectedCallTypeAudio.value != null){
                  Get.back(),
                  onPositiveButtonClick(),
                }
              },
              buttonBgColor: controller.isSelectedCallTypeAudio.value != null ?Colors.green : Colors.green[200],
              fontSize: 14,
              fontWeight: FontWeight.bold,
              height: 42,
            ),
          ),
          const SizedBox(
            width: 12,
          ),
        ],
      ),
    ]));
  }
}