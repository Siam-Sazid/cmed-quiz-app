import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../utils/color_util.dart';
import '../cmed_white_elevated_button.dart';
class FamilyMemberListBottomSheet extends StatefulWidget {
   FamilyMemberListBottomSheet({Key? key}) : super(key: key);

  @override
  State<FamilyMemberListBottomSheet> createState() => _FamilyMemberListBottomSheetState();
}

class _FamilyMemberListBottomSheetState extends State<FamilyMemberListBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height/2,
      color: CMEDColor.whiteColor,
      child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                color: CMEDColor.primaryColor,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        "assets/images/select_company_logo.svg",
                      ),
                      Text(
                        'label_select_company'.tr,
                        style: const TextStyle(
                            color: CMEDColor.whiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      InkWell(
                        child: const Icon(
                          Icons.cancel,
                          color: Colors.red,
                        ),
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
              ),


              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 16.0),
                      child: CMEDWhiteElevatedButton('label_done'.tr,()=>{
                        Get.back(),
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 12,
              ),
            ],
          )

      ),
    );
  }
}
