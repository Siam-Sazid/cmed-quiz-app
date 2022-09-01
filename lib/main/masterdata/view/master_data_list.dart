import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/masterdata/view/item_master_data.dart';
import 'package:flutter/material.dart';

import '../domain/dto/master_data_dto.dart';
class MasterDataList extends BaseStatefulWidget {
  List<MasterDataDTO> items;
  Function? onItemSelected;
  MasterDataList(this.items,{Key? key,this.onItemSelected}) : super(key: key);

  @override
  State<MasterDataList> createState() => _MasterDataListState();
}

class _MasterDataListState extends State<MasterDataList> {
  MasterDataDTO? selectedItem;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: false,
      scrollDirection:Axis.vertical ,
      itemCount: widget.items.length,
      itemBuilder: (BuildContext context, int index) {
        return ItemMasterData(widget.items[index],widget.items,onItemSelected: (data){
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
