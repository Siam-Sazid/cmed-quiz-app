import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../base/base_response_dto.dart';
import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/notification_dto.dart';
import 'i_notification_base_repository.dart';
import 'i_notification_remote_data_provider.dart';

class NotificationRepository implements INotificationBaseRepository {
  final INotificationRemoteDataProvider provider;

  NotificationRepository(this.provider);

  @override
  Future<Response<BaseResponseDTO<List<NotificationDTO>>>> receiveData(String param) async {
    final response = await provider.receiveData(param);
    debugPrint("response:$response");
    return response;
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
  Future receiveNotification(String path) {
    // TODO: implement receiveNotification
    throw UnimplementedError();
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
