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
  List<DoctorDTO>? doctorList;
  Function? doneAction;

  DoctorListBottomSheet({Key? key, this.doctorList, this.doneAction})
      : super(key: key);

  @override
  State<DoctorListBottomSheet> createState() => _DoctorListBottomSheetState();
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
                          SizedBox(
                            height: 160,
                            child: Visibility(
                              visible: widget.doctorList != null &&
                                  widget.doctorList!.isNotEmpty,
                              child: Expanded(
                                child: Scrollbar(
                                  child: ListView.builder(
                                    itemCount: widget.doctorList!.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return ItemDoctor(
                                        widget.doctorList![index],
                                        onClickAction: () => {},
                                      );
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
                              'label_done'.tr, () => {}),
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
