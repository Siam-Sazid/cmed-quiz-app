
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


class IqQuestionsPage extends GetView<IqQuestionsController> {

 static String PATH ='/iq_questions_page';

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
                controller.title,
            ),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                 ElevatedButton(

                   child:Icon(Icons.add),
                   onPressed: ()async{

                     await controller.loadItems();


                   },


                 ),

                  Obx(() =>
                  Expanded(

                      child:ListView.builder(
                        itemCount: controller.questionsDTO.length,

                        itemBuilder: (BuildContext context,  index) {
                          final question = controller.questionsDTO[index];
                          return ListTile(

                            title: Text(question.question.toString()),


                          );






                        },




                      )





                  )




                  )



                ],

              ),
            )





          ],


        ),

      ),

    );
  }
}
