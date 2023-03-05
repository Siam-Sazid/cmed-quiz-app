import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../data/i_faq_base_repository.dart';
import '../../domain/dto/faq_dto.dart';

class FaqDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var notification = FaqDTO(
          -1,
          'Faq Question',
          'Faq Question',
          'Faq Answer',
          'Faq Answer',)
      .obs;

  final IFaqBaseRepository repository;

  FaqDetailsController({required this.repository});

  @override
  void onInit() {
    var notificationId = argumentData[0]['notificationId'];
    print(notificationId);
    super.onInit();
  }
}
