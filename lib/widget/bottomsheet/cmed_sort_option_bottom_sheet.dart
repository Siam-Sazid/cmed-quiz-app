import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../cmed_primary_elevated_button.dart';
import '../cmed_radio_button.dart';

class CMEDSortOptionBottomSheets extends BaseStatelessWidget {
  Function onClickAction;


  CMEDSortOptionBottomSheets(this.onClickAction);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 240.0,
      color: CMEDColor.whiteColor,
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'label_sort'.tr,
                      style: const TextStyle(
                          color: CMEDColor.primaryColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                    ),
                    InkWell(
                      child: const Icon(
                        Icons.cancel,
                        color: CMEDColor.colorGray,
                      ),
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              const Divider(
                height: 2,
              ),
              const SizedBox(
                height: 16,
              ),
              CMEDRadioButton((data){

              },[MasterDataDTO(labelEn: 'label_most_recent'.tr,value: 0),MasterDataDTO(labelEn: 'label_older'.tr,value: 1)]),
              const SizedBox(
                height: 8,
              ),
              const Spacer(),
              CMEDPrimaryElevatedButton('label_apply'.tr,()=>{
                Get.back(),
                onClickAction,
              }),
              const SizedBox(
                height: 24,
              ),
            ],
          )

      ),
    );
  }
}

