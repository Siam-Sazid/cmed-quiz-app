import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../utils/text_utils.dart';
import '../../../healthscreening/manual/domain/dto/screening_report_dto.dart';


class ItemScreeningType extends BaseStatefulWidget {
  final ScreeningTypeDTO item;
  final List<ScreeningTypeDTO> list;
  final Function? onItemClick;

  ItemScreeningType(this.item,this.list,this.onItemClick, {Key? key}) : super(key: key);

  @override
  State<ItemScreeningType> createState() => _ItemScreeningTypeState();
}

class _ItemScreeningTypeState extends State<ItemScreeningType> {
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
            // if(widget.item.id == ScreeningTypeDTO.TYPE_ALL_ID){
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
