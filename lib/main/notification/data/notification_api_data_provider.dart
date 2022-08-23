import 'dart:io';

import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:get/get_connect/connect.dart';

import '../../../base/base_response_dto.dart';
import '../../../env/environment.dart';
import '../domain/dto/get_notification_response_dto.dart';
import '../domain/dto/notification_dto.dart';
import 'i_notification_remote_data_provider.dart';

class NotificationDataProvider extends IRemoteDataProvider
    implements INotificationRemoteDataProvider {

  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  GetNotificationResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetNotificationResponseDTO?>> receiveData(String path) => getDataWithAuthorization<GetNotificationResponseDTO?>(path);

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future receiveNotification(String path) {
    initDecoder((data) => NotificationDTO.fromJson(data));
    return getDataWithAuthorization<NotificationDTO?>(path);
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
