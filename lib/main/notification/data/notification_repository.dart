import 'dart:ffi';

import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/get_notification_response_dto.dart';
import '../domain/dto/unseen_notification_count_dto.dart';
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
  Future<UnviewedNotificationDTO?> receiveUnseenNotificationCount(String path) async {
    try {
      Response<UnviewedNotificationDTO?>? response = await provider.receiveUnseenNotificationCount(path);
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
  Future<Response<void>?> updateNotificationCounter(String path) async {
    try {
      Response<void>? response = await provider.updateNotificationCounter(path);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<Response<void>?> updateReadDurationRemote(String path) async {
    try {
      Response<void>? response = await provider.updateReadDurationRemote(path);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<Response<void>?> updateViewStatus(String path, query) async {
    try {
      Response<void>? response = await provider.updateViewStatus(path, query);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }
}
