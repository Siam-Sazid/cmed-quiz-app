import 'package:cmed_user_app_flutter/main/search/presentation/controller/susastho_seba_kendro_list_controller.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/no_data_available.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../utils/color_util.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';

class SearchList extends GetView<SearchListController> {
  static String PATH = '/search_list';
  int i = 0;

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
            // Row(
            //   children: const [
            //     Padding(
            //       padding: EdgeInsets.fromLTRB(12.0 ,8.0,0.0,0.0),
            //       child: Text("Search",
            //           style: TextStyle(
            //             fontSize: 16,
            //             color: CMEDColor.blackColor,
            //             fontWeight: FontWeight.bold,
            //           )),
            //     ),
            //   ],
            // ),
            // Padding(
            //   padding: const EdgeInsets.fromLTRB(12.0,8.0,12.0,8.0),
            //   child: Row(
            //     crossAxisAlignment: CrossAxisAlignment.center,
            //     mainAxisAlignment: MainAxisAlignment.start,
            //     children: [
            //
            //       Expanded(
            //          flex: 5,
            //           child: SizedBox(
            //             height: 48,
            //             child: Card(
            //                 elevation: 2,
            //               margin: const EdgeInsets.symmetric(horizontal: 0),
            //               color: CMEDColor.accentBackgroundColor,
            //               shape: RoundedRectangleBorder(
            //                 borderRadius: BorderRadius.circular(8.0),
            //               ),
            //              child: const TextField(textAlignVertical: TextAlignVertical.center,
            //                  style: TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
            //                  obscureText:false,
            //                  decoration: InputDecoration(
            //                      hintText:"Search by Name",
            //                      border: InputBorder.none,
            //                      hintStyle: TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
            //                      // fillColor: CMEDColor.accentBackgroundColor,
            //                      filled: true)),
            //          ),
            //           )),
            //       const SizedBox(
            //         width: 8,
            //       ),
            //
            //       Expanded(
            //         flex: 1,
            //         child: SizedBox(
            //           height: 48,
            //           child: Card(
            //               elevation: 2,
            //             margin: const EdgeInsets.symmetric(horizontal: 0),
            //             color: CMEDColor.accentBackgroundColor,
            //             shape: RoundedRectangleBorder(
            //               borderRadius: BorderRadius.circular(8.0),
            //             ),
            //           child: Padding(
            //             padding: const EdgeInsets.all(8.0),
            //             child: SvgPicture.asset(
            //               width: 24,
            //               "assets/images/search/search.svg",
            //             ),
            //           ),
            //       ),
            //         )
            //       ),
            //     ],
            //   ),
            // ),

            Obx(
              () => Visibility(
                visible: controller.isLoading.value ||  controller.searchList.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListView.builder(
                          itemCount: controller.searchList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return ItemSearch(
                              controller.searchList[index],controller.imagePath.value,
                              onClickAction: (){
                                 i = index;
                                showItem((onItemSelect){
                                  controller.searchList[index];
                                });
                              },
                            );
                          },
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

  void showItem(Function onItemSelect) {
    CMEDBottomSheetNavigator.openSearchBottomSheet(controller.searchList[i]);
  }
}
