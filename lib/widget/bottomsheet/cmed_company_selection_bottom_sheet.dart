import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../main/masterdata/domain/dto/master_data_dto.dart';
import '../../main/telemedicine/domain/dto/company_dto.dart';
import '../cmed_checkbox.dart';
import '../cmed_dropdown_view.dart';


class CMEDCompanySelectionBottomSheets extends BaseStatelessWidget {
  Function onClickAction;
  final List<MasterDataDTO> dropdownItems;
  MasterDataDTO? selectedItem;
  bool? isHideRemember;

  CMEDCompanySelectionBottomSheets(this.dropdownItems,this.onClickAction,{this.selectedItem,this.isHideRemember}){
    if(selectedItem == null || selectedItem?.value == null) {
      selectedItem = dropdownItems[0];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: (isHideRemember??false)?295.0:320,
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

              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 16.0),
                   child: Text(
                      'message_multiple_company'.tr,
                      style: const TextStyle(
                          color: CMEDColor.blackColor,
                          fontSize: 14,
                          fontWeight: FontWeight.normal),
                    ),



                ),
              const SizedBox(
                height: 4,
              ),
              CMEDDropdownWidget (dropdownItems,dropdownTitle:selectedItem?.labelEn,onItemSelected: (data){
                selectedItem = data;
              },),
              const SizedBox(
                height: 4,
              ),
              Visibility(
                visible: !(isHideRemember??false),
                child: CMEDCheckbox(false,label: 'label_do_not_ask_'.tr,onChecked: (data){
                  if(data is bool){
                    getStorage.write(PrefKey.keyIsDoNotAskAgain,data);
                    if(data){
                      getStorage.write(PrefKey.keySavedCompanyDTO,CompanyDTO(companyName: selectedItem?.labelEn,companyUserId: selectedItem?.value, type: selectedItem?.extra).toJson());
                    }else {
                      getStorage.write(PrefKey.keySavedCompanyDTO,null);
                    }
                  }
                },),
              ),

              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 16.0),
                      child: CMEDWhiteElevatedButton('label_done'.tr,()=>{
                        onClickAction(selectedItem),
                        Get.back(),
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 24,
              ),
            ],
          )

      ),
    );
  }
}

