import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import '../../../../utils/text_utils.dart';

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
          Padding(
            padding: const EdgeInsets.all(8),
            child: CircleAvatar(
              radius: 28,
              backgroundColor: Colors.grey.shade100,
              backgroundImage: NetworkImage(
                familyMember.getPhotoUrl(),
              ),
            ),
            // child: SvgPicture.asset(width: 48,"assets/images/default_user.svg")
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
                Text(familyMember.relationWithHouseholdHeadObj?.labelEn ??'Self',
                    style: CMEDTextUtils.listItemSubTitleTextStyle),
                Text(
                  "Age: ${familyMember.ageInText ?? ''}",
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
