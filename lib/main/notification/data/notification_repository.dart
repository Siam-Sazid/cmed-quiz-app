import 'package:flutter/material.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/notification_dto.dart';
import 'i_notification_base_repository.dart';
import 'i_notification_remote_data_provider.dart';

class NotificationRepository implements INotificationBaseRepository {
  final INotificationRemoteDataProvider provider;

  NotificationRepository(this.provider);

  @override
  Future<List<NotificationDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    debugPrint("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
  }

  @override
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
}
