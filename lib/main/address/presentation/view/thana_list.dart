import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/view/item_thana.dart';
import 'package:flutter/material.dart';

class ThanaList extends BaseStatefulWidget {
  List<Upazila> items;
  Function? onItemSelected;
  ThanaList(this.items,{Key? key,this.onItemSelected}) : super(key: key);

  @override
  State<ThanaList> createState() => _ThanaListState();
}

class _ThanaListState extends State<ThanaList> {
  Upazila? selectedItem;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: false,
      scrollDirection:Axis.vertical ,
      itemCount: widget.items.length,
      itemBuilder: (BuildContext context, int index) {
        return ItemThana(widget.items[index],widget.items,onItemSelected: (data){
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
