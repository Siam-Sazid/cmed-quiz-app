import 'package:cmed_user_app_flutter/main/article/domain/dto/article_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:convert';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class IqQuestionsController extends IBaseController {

  String title= 'Check your childs iq';
  RxList< QuestionsDTO> questionsDTO = < QuestionsDTO>[].obs;

  Future<void> loadItems() async {
    // Replace 'your_json_file.json' with the actual file name
    String jsonString = await rootBundle.loadString('assets/your_json_file.json');
    List<dynamic> jsonList = jsonDecode(jsonString);
    questionsDTO.assignAll(jsonList.map((data) => QuestionsDTO(
      id: data['id'],
      number: data['number'],
      question: data['question'],
      options: data['options'],
      correct_answer: data['correct_answer'],
    )).toList());
  }


 // @override
  //void onInit() {
  //  super.onInit();
   // getArticleList();
 // }

  void getArticleList() {}




}