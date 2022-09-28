import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/domain/dto/screening_report_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../main/healthrecord/presentation/view/item_screening_type.dart';
import '../cmed_primary_elevated_button.dart';

class CMEDScreeningReportFilterBottomSheets extends BaseStatefulWidget {
  Function onClickAction;
  List<ScreeningTypeDTO> list;
  bool isAllSelected = false;
  ScreeningTypeDTO header = ScreeningTypeDTO(id: ScreeningTypeDTO.TYPE_ALL_ID, name: "All", nameBn: "সকল", code: "ALL",isSelected: false);

  CMEDScreeningReportFilterBottomSheets(this.onClickAction, this.list, {Key? key}){
    checkIfAllSelected();
  }

  checkIfAllSelected(){
    for(ScreeningTypeDTO s in list){
      isAllSelected = s.isSelected ?? false;
      if(!isAllSelected)return;
    }
    header.isSelected = isAllSelected;
  }

  @override
  State<CMEDScreeningReportFilterBottomSheets> createState() => _CMEDScreeningReportFilterBottomSheetsState();
}

class _CMEDScreeningReportFilterBottomSheetsState extends State<CMEDScreeningReportFilterBottomSheets> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: (MediaQuery.of(context).size.height) / 2,
      color: CMEDColor.whiteColor,
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'label_filter'.tr,
                      style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    InkWell(
                      child: const Icon(
                        Icons.cancel,
                        color: CMEDColor.colorGray,
                      ),
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              const Divider(
                height: 2,
              ),
              ItemScreeningType(widget.header, widget.list, (ScreeningTypeDTO data) {
                for (var element in widget.list) {element.isSelected = data.isSelected;}
                setState(() {
                  debugPrint("item change");
                });
              }),

              Expanded(
                child: ListView.builder(
                  itemCount: widget.list.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ItemScreeningType(widget.list[index], widget.list, (ScreeningTypeDTO data) {
                      if (data.isSelected != true) {
                        widget.header.isSelected = false;
                      }else {
                        for(ScreeningTypeDTO s in widget.list){
                          widget.isAllSelected = s.isSelected ?? false;
                          if(!widget.isAllSelected)return;
                        }
                        widget.header.isSelected = widget.isAllSelected;
                      }
                      setState(() {
                        debugPrint("item change");
                      });
                    });
                  },
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              CMEDPrimaryElevatedButton(
                  'label_apply'.tr,
                  () => {
                        Get.back(),
                        widget.onClickAction(),
                      }),
              const SizedBox(
                height: 24,
              ),
            ],
          )),
    );
  }
}
