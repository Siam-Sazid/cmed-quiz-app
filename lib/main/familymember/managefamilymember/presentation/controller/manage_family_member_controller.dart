import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class ManageFamilyMemberController extends IBaseController {
  var familyMemberList = [].obs;
  final IBaseRepository repository;

  ManageFamilyMemberController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getSearchResult();
  }

  getSearchResult() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getFamilyMembersUrl(loggedUserDTO?.id ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value) {
      isLoading.value = false;
      familyMemberList.value = value;
      debugPrint(value);
    });
  }
}