import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:get/get.dart';

import '../../../base/base_binding.dart';
//import '../../../../base/base_repositroy.dart';
//IBaseRepository repository ;
class IqQuestionsBinding extends BaseBinding {


  
  @override
  void dependencies() {
    Get.lazyPut(() => IqQuestionsController());
//late final  IBaseRepository repository;
 //Get.put(IqQuestionsController(repository));
    //Get.put(IqQuestionsController();
    //Get.put(TelemedicineRepository(Get.find<TelemedicineDataProvider>()));
  }
}



