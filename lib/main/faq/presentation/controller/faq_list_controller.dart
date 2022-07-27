import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class FaqListController extends IBaseController {
  var faqList = [].obs;
  final IBaseRepository repository;

  FaqListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getFaqs(0);
  }

  getFaqs(int userId) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getFaqListUrl(userId)).then((value) {
      isLoading.value = false;
      faqList.value = value;
      debugPrint(value);
    });
  }
}
