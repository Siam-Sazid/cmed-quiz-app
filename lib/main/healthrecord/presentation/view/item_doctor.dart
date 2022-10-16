import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/doctor_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../base/base_stateful_widget.dart';
import '../../../../utils/text_utils.dart';


class ItemDoctor extends BaseStatefulWidget {
  final DoctorDTO item;
  final List<DoctorDTO> list;
  final Function? onItemClick;

  ItemDoctor(this.item,this.list,this.onItemClick, {Key? key}) : super(key: key);

  @override
  State<ItemDoctor> createState() => _ItemDoctorState();
}

class _ItemDoctorState extends State<ItemDoctor> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      margin: const EdgeInsets.symmetric(horizontal: 12),
      width: MediaQuery.of(context).size.width,
      child: InkWell(
        onTap: () => {
          setState(() {
            widget.item.isSelected = !(widget.item.isSelected??false);
            // if(widget.item.id == ItemDoctorDTO.TYPE_ALL_ID){
            //   for (var element in widget.list) {element.isSelected = widget.item.isSelected;}
            // }else{
            //   if(!(widget.item.isSelected ?? false)){
            //
            //   }
            // }
            if( widget.onItemClick!=null) {
              widget.onItemClick!(widget.item);
            }
          }),
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            SvgPicture.asset(
                width: 16,
                height: 16,
                widget.item.isSelected ?? false ? 'assets/images/common/ic_checked.svg':'assets/images/common/ic_unchecked.svg'),


            const  SizedBox(width: 8.0,),
            Padding(
              padding: const EdgeInsets.all(1.0),
              child: Text(
                widget.item.name ?? '',
                style: CMEDTextUtils.listItemTextStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
