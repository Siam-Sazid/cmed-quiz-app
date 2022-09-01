import 'package:avatar_glow/avatar_glow.dart';
import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../main/familymember/addfamilymember/presentation/view/add_family_member_page.dart';
import '../../main/familymember/domain/dto/family_member_dto.dart';
import '../../main/familymember/managefamilymember/presentation/view/manage_family_member_page.dart';
import '../../main/familymember/presentation/view/item_family_member.dart';
import '../../utils/color_util.dart';
import '../no_data_available.dart';

class FamilyMemberListBottomSheet extends BaseStatelessWidget {
  List<FamilyMember>? familyMemberList;
  Function? addNewMemberAction;
  Function? onItemSelect;
  Function? manageFamilyMemberAction;

  FamilyMemberListBottomSheet(
      {Key? key,
      this.onItemSelect,
      this.familyMemberList,
      this.addNewMemberAction,
      this.manageFamilyMemberAction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: familyMemberList == null
          ? (MediaQuery.of(context).size.height / 2.8)
          : (MediaQuery.of(context).size.height / 2),
      color: CMEDColor.whiteColor,
      child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                color: CMEDColor.whiteColor,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset(
                        "assets/images/familymember/ic_family.svg",
                      ),
                      Expanded(
                        flex: 5,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2.0, horizontal: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'label_select_family_member'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.blackColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 2.0,
                              ),
                              Text(
                                'label_family_member_selection_message'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.blackColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.normal),
                                maxLines: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        child: const Icon(
                          Icons.cancel,
                          color: Colors.grey,
                        ),
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Divider(
                  height: 5.0,
                  color: CMEDColor.primaryColor,
                ),
              ),
              Visibility(
                visible:
                    familyMemberList != null && familyMemberList!.isNotEmpty,
                child: Expanded(
                  child: Scrollbar(
                    child: ListView.builder(
                      itemCount: familyMemberList?.length ?? 0,
                      itemBuilder: (BuildContext context, int index) {
                        return ItemFamilyMember(familyMemberList![index],
                            onClickAction: (data)  {
                                  if (onItemSelect != null) {
                                    onItemSelect!(data);
                                  }
                                });
                      },
                    ),
                  ),
                ),
              ),
              Visibility(
                  visible:
                      familyMemberList == null || familyMemberList!.isEmpty,
                  child: const SizedBox(
                    height: 8.0,
                  )),
              Visibility(
                  visible:
                      familyMemberList == null || familyMemberList!.isEmpty,
                  child: NoDataView(
                    message: 'message_no_family_member'.tr,
                    imagePath: "assets/images/common/no_data_found_1.svg",
                    imageHeight: 120,
                  )),
              const SizedBox(
                height: 4,
              ),
              InkWell(
                onTap: () {
                  Get.back();
                  Get.toNamed(ManageFamilyMemberPage.PATH);
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 24,
                    ),
                    AvatarGlow(
                      glowColor: CMEDColor.primaryColor,
                      endRadius: 24.0,
                      showTwoGlows: true,
                      repeat: true,
                      repeatPauseDuration: const Duration(milliseconds: 200),
                      child: Material(
                        // Replace this child with your own
                        elevation: 4.0,
                        shape: const CircleBorder(),
                        shadowColor: CMEDColor.primaryColor,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 20.0,
                          child: SvgPicture.asset(
                            "assets/images/familymember/ic_manage_family_member.svg",
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Text(
                      'label_manage_family_member'.tr,
                      style: const TextStyle(
                          color: CMEDColor.blackColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              InkWell(
                onTap: () {
                  Get.back();
                  Get.toNamed(AddFamilyMemberPage.PATH);
                },
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 24,
                    ),
                    AvatarGlow(
                      glowColor: CMEDColor.primaryColor,
                      endRadius: 24.0,
                      showTwoGlows: true,
                      repeat: true,
                      repeatPauseDuration: const Duration(milliseconds: 200),
                      child: Material(
                        // Replace this child with your own
                        elevation: 4.0,
                        shape: const CircleBorder(),
                        shadowColor: CMEDColor.primaryColor,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 20.0,
                          child: SvgPicture.asset(
                            "assets/images/familymember/ic_add_user.svg",
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 4,
                    ),
                    Text(
                      'label_add_new_member'.tr,
                      style: const TextStyle(
                          color: CMEDColor.blackColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 12,
              ),
            ],
          )),
    );
  }
}
