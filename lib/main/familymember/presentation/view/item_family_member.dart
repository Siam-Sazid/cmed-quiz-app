import 'package:age_calculator/age_calculator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_header_without_back.dart';

class ItemFamilyMember extends StatelessWidget {
  final FamilyMember familyMember;
  Function? onClickAction;

  ItemFamilyMember(
    this.familyMember, {
    this.onClickAction,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=>{
        if(onClickAction!=null)
          onClickAction!(familyMember),
    },
      child: Row(
        children: [
          const SizedBox(
            width: 8,
          ),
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
                  width: Utils.DEFAULT_PROFILE_IMAGE_SIZE_SMALL,
                  height: Utils.DEFAULT_PROFILE_IMAGE_SIZE_SMALL,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                    image: DecorationImage(
                        image: imageProvider, fit: BoxFit.cover),
                  ),
                ),
                placeholder: (context, url) => SvgPicture.asset("assets/images/default_user.svg",width: Utils.DEFAULT_PROFILE_IMAGE_SIZE_SMALL,),
                errorWidget: (context, url, error) => SvgPicture.asset("assets/images/default_user.svg",width: Utils.DEFAULT_PROFILE_IMAGE_SIZE_SMALL),
              ),
              // child: SvgPicture.asset(width: 48,"assets/images/default_user.svg")
            ),
          ),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(familyMember.getFullName(),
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
              children: [
                Text(familyMember.relationWithHouseholdHeadObj?.getLabel() ??'label_self'.tr,
                    style: CMEDTextUtils.listItemSubTitleTextStyle),
                Text(
                  "${'label_age'.tr}: ${familyMember.ageInText ?? AgeCalculator.age(DateTime.fromMillisecondsSinceEpoch(familyMember.birthday ?? 0)).years}",
                  style: CMEDTextUtils.listItemSubTitleTextStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
