import 'package:cmed_user_app_flutter/widget/cmed_checkbox.dart';
import 'package:flutter/material.dart';

import '../../domain/dto/lab_test_dto.dart';

class ItemLabTest extends StatelessWidget {
  final LabTestDTO labTest;
  Function? onClickAction;

  ItemLabTest(
    this.labTest, {
    this.onClickAction,
  });

  @override
  Widget build(BuildContext context) {
    return CMEDCheckbox(
      false,
      label: '${labTest.name}',
    );
  }
}
