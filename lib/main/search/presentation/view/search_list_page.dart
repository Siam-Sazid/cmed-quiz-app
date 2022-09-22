import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/no_data_available.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/cmed_dropdown_item_view.dart';
import '../../../address/domain/dto/district_dto.dart';
import '../../../address/presentation/dialog/address_dialog.dart';
import '../controller/search_list_controller.dart';

class SearchListPage extends GetView<SearchListController> {
  static String PATH = '/search_list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
             controller.title.value
            ),
            const SizedBox(
              height: 8,
            ),

            Row(
              children: [
                const SizedBox(width: 16,),
                Expanded(
                  child:  Text(
                  'label_division'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                ),
                const SizedBox(width: 12,),
                Expanded(
                  child:  Text(
                    'label_district'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                ),
                const SizedBox(width: 16,),
              ],
            ),
            const SizedBox(height: 4,),

             Row(
              children: [
                const SizedBox(width: 16,),
               Obx(() => Expanded(
                  child: CMEDDropdownItemView(controller.division.value.nameEn ?? 'label_all'.tr,(){
                    if(controller.divisionList.isEmpty){
                      controller.getDivisionList();
                      controller.getAllDistrict();
                      return;
                    }
                    AddressDialogs.showDivisionDropdownListDialog(controller.divisionList, controller.division.value,onItemSelected: (data){
                      controller.division.value = data;
                      controller.district.value = District();
                      controller.getDistrictListByDivision();
                      controller.getSearchResult();
                    });
                  }),
               ), ),
                const SizedBox(width: 12,),
               Obx(() =>  Expanded(
                  child: CMEDDropdownItemView(controller.district.value.nameEn ?? 'label_all'.tr,(){
                    if(controller.districtList.isEmpty){
                      controller.getDivisionList();
                      controller.getAllDistrict();
                      return;
                    }
                    AddressDialogs.showDistrictDropdownListDialog(controller.filteredDistrictList, controller.district.value,onItemSelected: (data){
                      controller.district.value = data;
                      controller.getSearchResult();
                    });
                  }),
               ), ),
                const SizedBox(width: 16,),
              ],
            ),

            Obx(
              () => Visibility(
                visible: controller.isLoading.value ||  controller.searchList.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Obx((){
                          return ListView.builder(
                            controller: controller.scrollController,
                            itemCount: controller.searchList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return ItemSearch(
                                controller.searchList[index],controller.imagePath.value,
                                onClickAction: (){
                                  showItem((onItemSelect){
                                    controller.searchList[index];
                                  },controller.searchList[index]);
                                },
                              );
                            },
                          );
  }
                        ),

                      ),
                      Visibility(
                          visible: controller.isLoading.value,
                          child:
                          const Center(child: CircularProgressIndicator())),
                    ],
                  ),
                ),
              ),
            ),
            Obx(() => Visibility(
                visible: !controller.isLoading.value  && controller.searchList.isEmpty,
                child: const SizedBox(
                  height: 8.0,
                ))),
            Obx(() => Visibility(
                visible: !controller.isLoading.value && controller.searchList.isEmpty,
                child: NoDataView(
                  message: 'message_no_facility'.tr,
                ))),
          ],
        ),
      ),
    );
  }

  void showItem(Function onItemSelect,FacilityDTO facilityDTO) {
    CMEDBottomSheetNavigator.openSearchBottomSheet(facilityDTO);
  }
}
