import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/get_notification_response_dto.dart';
import 'i_notification_base_repository.dart';
import 'i_notification_remote_data_provider.dart';

class NotificationRepository implements INotificationBaseRepository {
  final INotificationRemoteDataProvider provider;

  NotificationRepository(this.provider);

  @override
  Future<List<NotificationDTO?>?> receiveData(String param) async {
    try {
      Response<GetNotificationResponseDTO?>? response = await provider.receiveData(param);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body?.content;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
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

  @override
  Future<NotificationDTO?> receiveNotification(String path) async {
    try {
      Response<NotificationDTO?>? response = await provider.receiveNotification(path);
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

  @override
  Future receiveUnseenNotificationCount(String path) {
    // TODO: implement receiveUnseenNotificationCount
    throw UnimplementedError();
  }

  @override
  Future updateNotification(String path) {
    // TODO: implement updateNotification
    throw UnimplementedError();
  }

  @override
  Future updateNotificationAction(String path) {
    // TODO: implement updateNotificationAction
    throw UnimplementedError();
  }

  @override
  Future updateNotificationCounter(String path) {
    // TODO: implement updateNotificationCounter
    throw UnimplementedError();
  }

  @override
  Future updateReadDurationRemote(String path) {
    // TODO: implement updateReadDurationRemote
    throw UnimplementedError();
  }

  @override
  Future updateViewStatus(String path) {
    // TODO: implement updateViewStatus
    throw UnimplementedError();
  }
}
