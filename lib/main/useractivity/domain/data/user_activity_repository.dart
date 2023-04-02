import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../dto/user_activity.dart';

class UserActivityRepository implements IBaseRepository {
  final IDataProvider provider;

  UserActivityRepository(this.provider);

  @override
  Future receiveData(String param) async {
    throw UnimplementedError();
  }

  @override
  Future<UserActivity?> sendData(String param, dynamic data) async {
    try {
      Response<UserActivity?>? response = await provider.sendData(param, data);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }
}
