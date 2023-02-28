import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../prefkey/pref_key.dart';
import '../../data/contact_cmed_repository.dart';
import '../../domain/dto/feedback_dto.dart';

class ContactCMEDController extends IBaseController {
  final ContactCMEDRepository repository;
  var feedbackDTO = FeedbackDTO();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController titleController;
  var title = '';

  late TextEditingController contactEmailController;
  var contactEmail= '';

  late TextEditingController queryController;
  var message = '';

  ContactCMEDController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    titleController = TextEditingController(text: '');
    contactEmailController = TextEditingController(text: selectedUserDTO.value.loggedUserProfile?.email??'');
    queryController = TextEditingController(text: '');
  }

  postFeedback() {
    if (isLoading.value) return;
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    formKey.currentState?.save();
    feedbackDTO.feedbackFrom = selectedUserDTO.value.loggedUserProfile?.userId??0;
    feedbackDTO.title = titleController.value.text;
    feedbackDTO.email = contactEmailController.value.text;
    feedbackDTO.message = queryController.value.text;


    if(getStorage.read(PrefKey.keyIsLoggedIn) == true) {
      repository.sendData(AllUrl.sendFeedbackUrl(), feedbackDTO.toJson()).then((value) => {
          if (value != null){
            isSuccess.value = true,
           CMEDToastUtils.showSuccessToast('message_feedback_success'.tr),
            Get.back(),
          }
          else {
            isSuccess.value = false,
            CMEDToastUtils.showErrorToast('message_feedback_fail'.tr)
          },
         isLoading.value = false
        });
    } else {
      repository.sendDataWithoutLogin(AllUrl.sendFeedbackUrl(), feedbackDTO.toJson()).then((value) => {
          if (value != null){
            isSuccess.value = true,
           CMEDToastUtils.showSuccessToast('message_feedback_success'.tr),
            Get.back(),
          }
          else {
            isSuccess.value = false,
            CMEDToastUtils.showErrorToast('message_feedback_fail'.tr)
          },
         isLoading.value = false
        });
    }
  }

  String? validateInput(String value) {
    if (value.trim().isEmpty) {
      return 'error_message_empty_field'.tr;
    }
    return null;
  }

  String? validatePhoneEmailNumber(String value) {
    if (GetUtils.isPhoneNumber(value.trim()) || GetUtils.isEmail(value.trim()) ) {
      return null;
    }
    return 'error_message_invalid_data'.tr;
  }


  @override
  void onClose() {
    super.onClose();
    titleController.dispose();
    contactEmailController.dispose();
    queryController.dispose();
  }
}
