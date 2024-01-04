import 'package:cmed_user_app_flutter/main/article/domain/dto/article_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/result_page.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:convert';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import 'dart:async' show Future;
import 'package:flutter/services.dart' show rootBundle;

//import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/item_result_page.dart';
//import 'dart:convert';
//import 'package:flutter/services.dart';

class IqQuestionsController extends IBaseController {


  String title= 'Check your childs iq';
  int mentalAge = 0;
  double iq = 0.0;
  List<QuestionsDTO> list =  [
    {
      "id": 1,
      "number": 1,
      "question": "What is the color of blood?",
      "options": ["Blue", "Yellow", "Black", "Red","None of the above"],
      "correct_answer": "Red"
    },
    {
      "id": 2,
      "number": 2,
      "question": "What are clothes made of?",
      "options": ["Cloth", "Paper", "Wood", "Glass", "None of the above"],
      "correct_answer": "None of the above"
    },
    {
      "id": 3,
      "number": 3,
      "question": "Which has the sweetest taste?",
      "options": ["Spaghetti", "Hot dogs", "Honey", "Peanut Butter","None of the above"],
      "correct_answer": "Honey"
    },
    {
      "id": 4,
      "number": 4,
      "question": "Which tastes the most sour?",
      "options": ["Apple", "Banana", "Orange", "Lemon", "I don't know"],
      "correct_answer": "Lemon"
    },
    {
      "id": 5,
      "number": 5,
      "question": "Which is the hottest?",
      "options": ["Light bulb", "Pancake", "Flame", "Gun", "I don't know"],
      "correct_answer": "Flame"
    },
    {
      "id": 6,
      "number": 6,
      "question": "Which is the coldest?",
      "options": ["Ice", "Water", "Rain", "Glass", "I don't know"],
      "correct_answer": "Ice"
    },
    {
      "id": 7,
      "number": 7,
      "question": "Which is used for making holes in wood?",
      "options": ["Pliers", "Hammer", "Plane", "Drill","I don't know"],
      "correct_answer": "Drill"
    },
    {
      "id": 8,
      "number": 8,
      "question": "Which is used when playing baseball?",
      "options": ["Basket", "Racket", "Mitt", "Stick", "I don't know"],
      "correct_answer": "Mitt"
    },
    {
      "id": 9,
      "number": 9,
      "question": "Which is used when making clothes?",
      "options": ["String", "Plastic", "Pattern", "Nails", "I don't know"],
      "correct_answer": "String"
    },
    {
      "id": 10,
      "number": 10,
      "question": "Which is used to make concrete?",
      "options": ["Mud", "Sand", "Plaster", "Asphalt", "I don't know"],
      "correct_answer": "Sand"
    },
    {
      "id": 11,
      "number": 11,
      "question": "Which can cause disease?",
      "options": ["Bacteria", "Baldness", "Bones", "Blood", "I don't know"],
      "correct_answer": "Bacteria"
    },
    {
      "id": 12,
      "number": 12,
      "question": "Which is the longest snake?",
      "options": ["Garter", "Cobra", "Rattle", "Python", "I don't know"],
      "correct_answer": "Python"
    },
    {
      "id": 13,
      "number": 13,
      "question": "Which grows on a tree?",
      "options": ["Coconut", "Pineapple", "Blueberry", "Coffee bean", "I don't know"],
      "correct_answer": "Coconut"
    },
    {
      "id": 14,
      "number": 14,
      "question": "Which is not a fruit?",
      "options": ["Mango", "Grape", "Tomato", "Potato", "I don't know"],
      "correct_answer": "Tomato"
    },
    {
      "id": 15,
      "number": 15,
      "question": "Which is cooked in an oven?",
      "options": ["Doughnut", "Waffle", "Cake", "Pancake", "I don't know"],
      "correct_answer": "Cake"
    }
  ].map((json) => QuestionsDTO.fromJson(json) as QuestionsDTO).toList();


  RxInt currentQuestionIndex = 0.obs;
  //int currentQuestion = 1;
  var score = 0.obs;

  void handleOptionSelected(String selectedOption) {
    // Handle option selection logic here
    // Check if the selected option is correct, update score, etc.
    if (currentQuestionIndex < list.length - 1) {
      if (list[currentQuestionIndex.value].correct_answer == selectedOption) {
        // Increment the score for correct answers
        score.value += 1;
      }
      currentQuestionIndex++;
    } else {

       mentalAge = calculateMentalAge(score.value);
      // Calculate IQ using the formula: IQ = (Mental Age / Chronological Age) * 100
      int chronologicalAge = 10; // Assuming a chronological age of 10 years
      iq = (mentalAge / chronologicalAge) * 100;
      // Display results
      print('Mental Age: $mentalAge');
      print('IQ: $iq');
      // Navigate to the results page
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => ResultsPage(mentalAge: mentalAge, iq: iq),
      //   ),
      // );

         Get.to(() => ResultPage());
      // You reached the end of the quiz. Handle accordingly.
      // For now, let's reset to the first question.
      currentQuestionIndex.value = 0;
    }
  }
  int calculateMentalAge(int score) {
    // Adjust the formula based on your scoring system
    // This is a simple example, and you may need to fine-tune it based on your specific requirements
    return score * 2;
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







}