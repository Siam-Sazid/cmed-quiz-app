import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import 'edit_family_member_page.dart';


class ItemManageFamilyMember extends StatelessWidget {
  final FamilyMember familyMember;
  Function? onClickAction;

  ItemManageFamilyMember(this.familyMember, {this.onClickAction, }) ;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        shadowColor: CMEDColor.primaryColor,
        child: Row(
          children: [
            const SizedBox(width: 8,
            height: 8,),
            Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                radius: 32,
                backgroundColor: Colors.grey.shade100,
                backgroundImage:
                const AssetImage('assets/images/profile_demo.png'),
              ),
            ),
            Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(familyMember.firstNameEn ?? '',
                          style: CMEDTextUtils.listItemTitleTextStyle),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        familyMember.phone ?? '',
                        style: CMEDTextUtils.listItemSubTitleTextStyle,
                      ),
                    ],
                  ),
                )),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children:  [
                  Text(familyMember.relationWithHouseholdHead.toString() ?? '',
                      style: CMEDTextUtils.listItemSubTitleTextStyle),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    familyMember.birthday.toString() ?? '',
                    style: CMEDTextUtils.listItemSubTitleTextStyle,
                  ),

                ],
              ),
            ),
            InkWell(
              onTap: () => {
                Get.toNamed(EditFamilyMemberPage.PATH),
              },
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0.0,8.0,8.0,8.0),
                child: SvgPicture.asset(
                  width:28.0,
                    "assets/images/ic_edit.svg",
                )
              ),
            ),

          ],
        ),
      ),
    );
  }
}
