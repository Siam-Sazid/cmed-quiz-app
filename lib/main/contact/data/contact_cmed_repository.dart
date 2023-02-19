import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/main/contact/data/contact_cmed_api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/contact/domain/dto/feedback_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactCMEDRepository implements IBaseRepository {
  final ContactCMEDDataProvider provider;

  ContactCMEDRepository(this.provider);

  @override
  Future<void> receiveData(String param) async {
    return;
  }

  @override
  Future<FeedbackDTO?> sendData(String param, dynamic data) async {
    try {
      final Response<FeedbackDTO?>? response =
          await provider.sendData(param, data);
      if (response == null || response.status.hasError) return null;
      return response.body;
    } catch (e) {
      debugPrint("e:$e");
      return null;
    }
  }

  Future<FeedbackDTO?> sendDataWithoutLogin(String param, dynamic data) async {
    try {
      final Response<FeedbackDTO?>? response =
          await provider.sendDataWithoutLogin(param, data);
      if (response == null || response.status.hasError) return null;
      return response.body;
    } catch (e) {
      debugPrint("e:$e");
      return null;
    }
  }
}
