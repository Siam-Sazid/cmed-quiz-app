import 'package:cmed_user_app_flutter/main/article/domain/dto/article_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:convert';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import 'dart:async' show Future;
import 'package:flutter/services.dart' show rootBundle;
//import 'dart:convert';
//import 'package:flutter/services.dart';

class IqQuestionsController extends IBaseController {

  // final IAddressRepository repository;
  String title= 'Check your childs iq';
  RxList<QuestionsDTO> list = <QuestionsDTO>[].obs;
  RxInt currentQuestion = 1.obs;
  var score = 0.obs;

  nextQuestion(int index){
   // print('index before add$index');
   // print('currentQuestion before add$currentQuestion');
   if (currentQuestion.value<list.length) {
   // index = currentQuestion.value + 1 ;
   //  print('current question after add $currentQuestion.value');
   //  print(' index after add$index');
   }else{
     print('finished');

   }


  }



  removeQuestion(int index){
    if(currentQuestion.value<list.length){

     index = currentQuestion.value - 1;
     print('Remove$index');


    }else{
      print('done');

    }



  }




  void removeItem(int index) {
    list.removeAt(index);
    //  items.removeAt(index);
    print('Items removed');
    //print(list.value);

  }




  getOptions(){
     if (isLoading.isTrue) return;
    isLoading.value = true;








  }




  //void getOptions(){
  // isLoading.value = true;
  // loadItems().first.then((value){
  //   if (value.isNotEmpty) {
  //     list.value = value;
       // ignore: avoid_print/   }
  //   isLoading.value = false;


 //  });


 // }

  //int index =1;

  Future<void> loadItems() async {
    try {
      // Replace 'your_json_file.json' with the actual file name
      String? jsonString = await rootBundle.loadString('assets/json/iq_questions.json');

      if (jsonString != null && jsonString.isNotEmpty) {
       list.addAll( QuestionsDTO.listFromJson(jsonDecode(jsonString)));
        
        
      } else {
        // Handle the case when the JSON string is null or empty
        print('Error: JSON string is null or empty');
        isLoading.value;
      }
    } catch (e) {
      // Handle other potential errors (e.g., file not found, JSON decoding error)
      print('Error loading JSON: $e');
    }
  }









  //Future<void> loadItems() async {
    // Replace 'your_json_file.json' with the actual file name
  //  String jsonString = await rootBundle.loadString('assets/iq_questions.json');
 //   List<dynamic> jsonList = jsonDecode(jsonString);
  //  list.addAll(jsonList.map((data) => QuestionsDTO(
  //    id: data['id'],
  //    number: data['number'],
  //    question: data['question'],
  //    options: data['options'],
  //    correct_answer: data['correct_answer'],
  //  )).toList());
 // }


  @override
  void onInit() {
    super.onInit();
   loadItems();
  }


 // void getArticleList() {}




}