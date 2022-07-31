import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import '../../../../utils/text_utils.dart';


class ItemFamilyMember extends StatelessWidget {
  final FamilyMember familyMember;
  Function? onClickAction;

  ItemFamilyMember(this.familyMember, {this.onClickAction, }) ;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 8,),
        Padding(
          padding: const EdgeInsets.all(8),
          child: CircleAvatar(
            radius: 24,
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
                  Text(familyMember.name ?? '',
                      style: CMEDTextUtils.listItemTitleTextStyle),
                  Text(
                    familyMember.contactNumber ?? '',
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
              Text(familyMember.relation ?? '',
                  style: CMEDTextUtils.listItemSubTitleTextStyle),
              Text(
                familyMember.age ?? '',
                style: CMEDTextUtils.listItemSubTitleTextStyle,
              ),

            ],
          ),
        ),

      ],
    );
  }
}
