import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/view/item_division.dart';
import 'package:flutter/material.dart';

class DivisionList extends BaseStatefulWidget {
  List<Division> items;
  Function? onItemSelected;
  DivisionList(this.items,{Key? key,this.onItemSelected}) : super(key: key);

  @override
  State<DivisionList> createState() => _DivisionListState();
}

class _DivisionListState extends State<DivisionList> {
  Division? selectedItem;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: false,
      scrollDirection:Axis.vertical ,
      itemCount: widget.items.length,
      itemBuilder: (BuildContext context, int index) {
        return ItemDivision(widget.items[index],widget.items,onItemSelected: (data){
          setState(() {
            selectedItem = data;
            if(widget.onItemSelected!=null){
              widget.onItemSelected!(selectedItem);
            }
          });
        },);
      },
    );
  }
}
