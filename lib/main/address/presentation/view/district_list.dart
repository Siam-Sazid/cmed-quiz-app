import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/view/item_district.dart';
import 'package:flutter/material.dart';

class DistrictList extends BaseStatefulWidget {
  List<District> items;
  Function? onItemSelected;
  DistrictList(this.items,{Key? key,this.onItemSelected}) : super(key: key);

  @override
  State<DistrictList> createState() => _DistrictListState();
}

class _DistrictListState extends State<DistrictList> {
  District? selectedItem;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: false,
      scrollDirection:Axis.vertical ,
      itemCount: widget.items.length,
      itemBuilder: (BuildContext context, int index) {
        return ItemDistrict(widget.items[index],widget.items,onItemSelected: (data){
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
