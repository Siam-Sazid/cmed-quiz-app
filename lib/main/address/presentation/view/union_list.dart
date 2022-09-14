import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/view/item_union.dart';
import 'package:flutter/material.dart';

class UnionList extends BaseStatefulWidget {
  List<Union> items;
  Function? onItemSelected;
  UnionList(this.items,{Key? key,this.onItemSelected}) : super(key: key);

  @override
  State<UnionList> createState() => _UnionListState();
}

class _UnionListState extends State<UnionList> {
  Union? selectedItem;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: false,
      scrollDirection:Axis.vertical ,
      itemCount: widget.items.length,
      itemBuilder: (BuildContext context, int index) {
        return ItemUnion(widget.items[index],widget.items,onItemSelected: (data){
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
