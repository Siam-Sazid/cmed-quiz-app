import 'dart:io';

import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:get/get_connect/connect.dart';

import '../../../base/base_response_dto.dart';
import '../../../env/environment.dart';
import '../domain/dto/get_notification_response_dto.dart';
import '../domain/dto/notification_dto.dart';
import '../domain/dto/unseen_notification_count_dto.dart';
import 'i_notification_remote_data_provider.dart';

class NotificationDataProvider extends IRemoteDataProvider implements INotificationRemoteDataProvider {

  @override
  Future<Response<GetNotificationResponseDTO?>> receiveData(String path) {
    initDecoder((data) =>  GetNotificationResponseDTO.fromJson(data));
    return getDataWithAuthorization<GetNotificationResponseDTO?>(path);
  }

  @override
  Future sendData(String param,data) {
    throw UnimplementedError();
  }

  @override
  Future receiveNotification(String path) {
    initDecoder((data) => NotificationDTO.fromJson(data));
    return getDataWithAuthorization<NotificationDTO?>(path);
  }

  @override
  Future<Response<UnviewedNotificationDTO?>?> receiveUnseenNotificationCount(String path) {
    initDecoder((data) => UnviewedNotificationDTO.fromJson(data));
    return getDataWithAuthorization<UnviewedNotificationDTO?>(path);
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
  Future<Response<void>?> updateNotificationCounter(String path) {
    initDecoder((data) => (data));
    return patchDataWithAuthorization<void>(path);
  }

  @override
  Future<Response<void>?> updateReadDurationRemote(String path) {
    initDecoder((data) => (data));
    return patchDataWithAuthorization<void>(path);
  }

  @override
  Future<Response<void>?> updateViewStatus(String path, query) {
    initDecoder((data) => (data));
    return patchDataWithAuthorization<void>(path, query: query);
  }

  @override
  Future sendFCMTokenRemote(String path) {
    initDecoder((data) => (data));
    return postDataWithAuthorization(path, null);
  }
}
