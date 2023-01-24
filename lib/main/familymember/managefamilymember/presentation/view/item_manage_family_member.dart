import 'package:age_calculator/age_calculator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_without_back.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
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
            const SizedBox(width: 8,),
            InkWell(
              onTap: (){
                if( familyMember.getPhotoUrl().isEmpty)return;
               CMEDHeaderWithoutBack.goToFullImageView(familyMember.getPhotoUrl());
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: CachedNetworkImage(
                  imageUrl: familyMember.getPhotoUrl(),
                  imageBuilder: (context, imageProvider) => Container(
                    width: Utils.DEFAULT_PROFILE_IMAGE_SIZE,
                    height:Utils.DEFAULT_PROFILE_IMAGE_SIZE,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade100,
                      image: DecorationImage(
                          image: imageProvider, fit: BoxFit.cover),
                    ),
                  ),
                  placeholder: (context, url) => SvgPicture.asset("assets/images/default_user.svg",width: Utils.DEFAULT_PROFILE_IMAGE_SIZE,),
                  errorWidget: (context, url, error) => SvgPicture.asset("assets/images/default_user.svg",width: Utils.DEFAULT_PROFILE_IMAGE_SIZE),
                ),
                // child: SvgPicture.asset(width: 48,"assets/images/default_user.svg")
              ),
            ),
            Expanded(
              flex: 6,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(familyMember.getFullName(),
                          style: CMEDTextUtils.listItemTitleTextStyle),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        "${familyMember.phone}",
                        style: CMEDTextUtils.listItemSubTitleTextStyle,
                      ),
                    ],
                  ),
                )),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children:  [
                    Text(familyMember.relationWithHouseholdHeadObj?.getLabel() ??'label_self'.tr,
                        style: CMEDTextUtils.listItemSubTitleTextStyle),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      "${'label_age'.tr}: ${familyMember.ageInText ?? AgeCalculator.age(DateTime.fromMillisecondsSinceEpoch(familyMember.birthday ?? 0)).years}",
                      style: CMEDTextUtils.listItemSubTitleTextStyle,
                    ),

                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () => {
             if(onClickAction!=null){
               onClickAction!(familyMember)
             }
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
