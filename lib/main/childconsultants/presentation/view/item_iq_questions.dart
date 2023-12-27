
import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

//import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';

//import 'package:flutter/cupertino.dart';

//import 'package:get/get.dart';


class ItemQuestionWidget extends BaseStatelessWidget {
  final QuestionsDTO questionData;

  ItemQuestionWidget({required this.questionData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Display Question Details
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Question ${questionData.number}:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            questionData.question!,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}

class ItemOptionsList extends BaseStatelessWidget {
  final List<String> options;
  final Function(String) onOptionSelected;

   ItemOptionsList({required this.options, required this.onOptionSelected});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      itemBuilder: (context, optionIndex) {
        return ListTile(
          title: Text(options[optionIndex]),
          onTap: () {
            onOptionSelected(options[optionIndex]);
          },
        );
      },
    );
  }
}


