
import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

//import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';

//import 'package:flutter/cupertino.dart';

//import 'package:get/get.dart';


class ItemQuestions extends BaseStatefulWidget {
  QuestionsDTO item;
  //final IqQuestionsController iqQuestionsController = Get.put(IqQuestionsController());
 // List<QuestionsDTO> list;

  //final Function? onItemSelected;

  ItemQuestions(this.item);// : super(key: key);//this.list,, {Key? key, this.onItemSelected}

  @override
  State<ItemQuestions> createState() => _ItemQuestionsState();
}

class _ItemQuestionsState extends State<ItemQuestions> {
  final IqQuestionsController iqQuestionsController = Get.put(IqQuestionsController());
  @override
  Widget build(BuildContext context) {
    //var option =widget.item.options!.join(',');

      return Padding(
        padding: const EdgeInsets.all(8.0),
       child: Column(
         children: [
           Row(

           // crossAxisAlignment: CrossAxisAlignment.center,
             // mainAxisAlignment: MainAxisAlignment.center,
           mainAxisSize: MainAxisSize.min,
             children: [
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Card(
                   child: Text(widget.item.number.toString()),

                ),
              ),
               Padding(
                 padding: const EdgeInsets.all(8.0),
               child: Card(
                  child: Text(widget.item.question!),

                 ),
               ),


             ],






             //  leading: Text(widget.item.number.toString()),
             //  title: Text(widget.item.question!),
              // subtitle: Text(widget.item.options.toString() ),
             ),

           Padding(
             padding: const EdgeInsets.all(8.0),
             child:
               ListView.builder(


                 //  scrollDirection: Axis.horizontal,

                   shrinkWrap: true,
                   itemCount: widget.item.options!.length,
                   itemBuilder: (context,int index){
                     return Center(
                       child: InkWell(
                         onTap: (){
                            setState(() {
                              print('current question before next question');
                              print(iqQuestionsController.currentQuestion);

                              print('Before next Question');
                             // print(widget.item.number.toString());
                            //  print(widget.item.question!);
                             // print(widget.item.options!);

                             // print( iqQuestionsController.removeItem(index))=null;
                          iqQuestionsController.nextQuestion(index);
                         // print('After next Question');
                         // print('current question');
                         // print(iqQuestionsController.currentQuestion);
                        //  print(widget.item.number.toString());
                         // print(widget.item.question!);
                        //  print(widget.item.options!);

                         // iqQuestionsController.removeQuestion(index);
                              iqQuestionsController.removeItem(index);
                              print('After removing');
                              print(index);
                              print('current question');
                              print(iqQuestionsController.currentQuestion);
                           print(widget.item.number.toString());
                           print(widget.item.question!);
                           print(widget.item.options!);




                            }); // print( iqQuestionsController.removeItem(index));

                         },
                         child: Card(
                           child: Text(
                             widget.item.options![index],



                           ),
                         ),
                       ),
                     );
                   }),

           ),





         ],
       ),
      );


  }
}


