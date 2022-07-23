import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class SearchListController extends IBaseController {
  var searchList = [].obs;
  final IBaseRepository repository;

  SearchListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getSearchResult();
  }

  getSearchResult() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getSearchResultListUrl()).then((value) {
      isLoading.value = false;
      searchList.value = value;
      debugPrint(value);
    });
  }
}