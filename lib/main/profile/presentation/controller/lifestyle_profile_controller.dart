import 'package:flutter/material.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:get/get.dart';

class LifeStyleProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var smokingHabitsSelectedItemIndex = (-1).obs;
  var showSmokingQuitDateInput = false.obs;
  late TextEditingController smokingQuitDateController;

  LifeStyleProfileController({repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    initData();

  }

  @override
  void onClose() {
    super.onClose();
    smokingQuitDateController.dispose();
  }

  initData() {
    smokingHabitsSelectedItemIndex.value = 1;
    smokingQuitDateController = TextEditingController();
  }
}