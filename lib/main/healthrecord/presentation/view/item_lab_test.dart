import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../base/base_stateful_widget.dart';
import '../../../../utils/text_utils.dart';
import '../../domain/dto/lab_test_dto.dart';

class ItemLabTest extends BaseStatefulWidget {
  final LabTestDTO item;
  final List<LabTestDTO> list;
  final Function? onItemClick;

  ItemLabTest(this.item,this.list,this.onItemClick, {Key? key}) : super(key: key);

  @override
  State<ItemLabTest> createState() => _ItemLabTestState();
}

class _ItemLabTestState extends State<ItemLabTest> {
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
