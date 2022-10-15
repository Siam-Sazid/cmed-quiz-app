import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../main/healthrecord/domain/dto/doctor_dto.dart';
import '../../main/healthrecord/domain/dto/lab_test_dto.dart';
import '../../main/healthrecord/presentation/view/item_doctor.dart';
import '../../main/healthrecord/presentation/view/item_lab_test.dart';
import '../../utils/color_util.dart';

class DoctorListBottomSheet extends StatefulWidget {
  DoctorDTO header = DoctorDTO(DoctorDTO.TYPE_ALL_ID, "All", "", 0, 0, "");
  List<DoctorDTO> doctorList;
  Function doneAction;
  bool isAllSelected = false;

  DoctorListBottomSheet({Key? key, required this.doctorList, required this.doneAction})
      : super(key: key);

  @override
  State<DoctorListBottomSheet> createState() => _DoctorListBottomSheetState();

  checkIfAllSelected(){
    for(DoctorDTO s in doctorList){
      isAllSelected = s.isSelected ?? false;
      if(!isAllSelected)return;
    }
    header.isSelected = isAllSelected;
  }
}
class _DoctorListBottomSheetState extends State<DoctorListBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.back();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: (MediaQuery.of(context).size.height),
        color: CMEDColor.backgroundColor,
        child: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(0.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'label_filter'.tr,
                          style: const TextStyle(
                              color: CMEDColor.primaryColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                        InkWell(
                          child: const Icon(
                            Icons.cancel,
                            color: Colors.red,
                          ),
                          onTap: () {
                            Get.back();
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Card(
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  'label_search_by_doctors_name'.tr,
                                  style: CMEDTextUtils.inputTextLabelStyle,
                                ),
                              )),
                          Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              child: CMEDTextField(
                                  'label_search_by_doctors_name'.tr)),
                          ItemDoctor(widget.header, widget.doctorList, (DoctorDTO data) {
                            for (var element in widget.doctorList) {element.isSelected = data.isSelected;}
                            setState(() {
                              debugPrint("item change");
                            });
                          }),
                          SizedBox(
                            height: 160,
                            child: Visibility(
                              visible: widget.doctorList.isNotEmpty,
                              child: Expanded(
                                child: Scrollbar(
                                  child: ListView.builder(
                                    itemCount: widget.doctorList.length,
                                    itemBuilder: (BuildContext context, int index) {
                                      return ItemDoctor(widget.doctorList[index], widget.doctorList, (DoctorDTO data) {
                                        if (data.isSelected != true) {
                                          widget.header.isSelected = false;
                                        }else {
                                          for(DoctorDTO s in widget.doctorList){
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
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 12.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: CMEDWhiteElevatedButton(
                              'label_done'.tr, () => {
                                Get.back(),
                            widget.doneAction()
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              )),
        ),
      ),
    );
  }
}
