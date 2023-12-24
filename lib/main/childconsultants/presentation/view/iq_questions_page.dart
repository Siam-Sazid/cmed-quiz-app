
import 'package:cmed_user_app_flutter/main/childconsultants/domain/dto/questions_dto.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/item_iq_questions.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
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

            Obx(() =>
            Visibility(
                visible: controller.isLoading.value  ||  controller.list.isNotEmpty,



          child:  Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ListView.builder(
                 // scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
               // itemCount: 1,
                 // itemCount: controller.nextQuestion(),
                 itemCount:controller.currentQuestion.value,


                //  itemCount: controller.list.length,
                  //physics: NeverScrollableScrollPhysics(),

                  itemBuilder: (BuildContext context,  index) {
                   // var options =controller.list[index].options!.join(',');
                  // print(options);
                 //   print(controller.list);

                   // final question = controller.list[index];
                    return ItemQuestions(


                        controller.list[index],




                        //controller


                    //  title: Text(controller.list[index].number!),


                     /* subtitle:  GestureDetector(
                    onTap: (){print(options);},
                     child: Text(options),



                      )*/


                     //subtitle: Text(options)

                     // subtitle:  Text(controller.list[index].correct_answer!),


                    );






                  },




                ),

                Visibility(
                    visible: controller.isLoading.value,
                    child:
                    const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))),





              ],
            ),
          )

            )


            ),

         //   Obx(() => Visibility(
          //    visible:  controller.isLoading.value = true,
          //   child: LinearProgressIndicator(

          //    ),
          //  ),
          //  ),



          ],


        ),

      ),

    );
  }
}
