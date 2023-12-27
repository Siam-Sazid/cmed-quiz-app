
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/item_iq_questions.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


//static String PATH ='/iq_questions_page';

class IqQuestionsPage extends StatelessWidget {
  static String PATH ='/iq_questions_page';
  final IqQuestionsController iqQuestionsController = Get.put(IqQuestionsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CMEDHeaderWithBackWithOutUserName(
              iqQuestionsController.title,
            ),

            Obx(() => ItemQuestionWidget(
              questionData: iqQuestionsController.list[iqQuestionsController.currentQuestionIndex.value],
            )),
            Obx(() => ItemOptionsList(
              options: iqQuestionsController.list[iqQuestionsController.currentQuestionIndex.value].options!,
              onOptionSelected: iqQuestionsController.handleOptionSelected,
            )),
          ],
        ),
      ),
    );
  }
}