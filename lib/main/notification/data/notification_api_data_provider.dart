import 'dart:io';

import 'package:get/get_connect/connect.dart';

import '../../../base/base_response_dto.dart';
import '../../../env/environment.dart';
import '../domain/dto/notification_dto.dart';
import 'i_notification_remote_data_provider.dart';

class NotificationDataProvider extends GetConnect
    implements INotificationRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<NotificationDTO>.from(
        list.map((x) => NotificationDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<Response<BaseResponseDTO<List<NotificationDTO?>>>> receiveData(String path) => get<BaseResponseDTO<List<NotificationDTO>>>(path);

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveNotificationFile(String path) {
    return get<File?>(path);
  }
}
