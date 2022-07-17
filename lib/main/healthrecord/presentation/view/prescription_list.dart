import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../controller/prescription_list_controller.dart';

class PrescriptionList extends GetView<PrescriptionListController> {

  static String PATH = '/prescription_list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: CMEDColor.backgroundColor,
        margin: const EdgeInsets.all(10.0),
        child: Row(
          children: [

          ],
        ),
      ),
    );
  }
}
