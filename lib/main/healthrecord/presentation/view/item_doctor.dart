import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/doctor_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_checkbox.dart';
import 'package:flutter/material.dart';
import '../../../../utils/text_utils.dart';


class ItemDoctor extends StatelessWidget {
  final DoctorDTO doctor;
  Function? onClickAction;

  ItemDoctor(this.doctor, {this.onClickAction, }) ;

  @override
  Widget build(BuildContext context) {
    return CMEDCheckbox(false, label: '${doctor.name}',);
  }
}
