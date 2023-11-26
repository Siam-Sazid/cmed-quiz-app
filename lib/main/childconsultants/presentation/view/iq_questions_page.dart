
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

            Obx(() =>
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: controller.list.length,

                itemBuilder: (BuildContext context,  index) {
                  var options =controller.list[index].options!.join(',');
                 print(options);
                 // final question = controller.list[index];
                  return ListTile(

                  //  title: Text(controller.list[index].number!),

                    leading: Text(controller.list[index].number!.toString()),
                    title: Text(controller.list[index].question!),
                    subtitle:  Text(options,)
                   // subtitle:  Text(controller.list[index].correct_answer!),


                  );






                },




              ),
            )




            )





          ],


        ),

      ),

    );
  }
}
