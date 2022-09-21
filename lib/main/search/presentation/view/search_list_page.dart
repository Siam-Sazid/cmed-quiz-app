import 'package:cmed_user_app_flutter/main/search/presentation/controller/susastho_seba_kendro_list_controller.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/no_data_available.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';

class SearchList extends GetView<SearchListController> {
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
