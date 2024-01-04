
import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
class ItemResultsPage extends BaseStatelessWidget {
  static String PATH ='/result_page';
  final int mentalAge;
  final double iq;

  ItemResultsPage({required this.mentalAge, required this.iq});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Mental Age: $mentalAge',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Text(
              'IQ: $iq',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
