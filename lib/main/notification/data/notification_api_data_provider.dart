import 'dart:io';

import 'package:get/get_connect/connect.dart';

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
  Future<List<NotificationDTO>> receiveData(String param) async {
    var prescriptions = [
      NotificationDTO(
          0,
          'Notification Title',
          'Notification Subtitle',
          'Notification Description',
          'http://cmed-core.com/api/notification/image/0',
          DateTime.now().millisecondsSinceEpoch),
      NotificationDTO(
          1,
          'Notification Title',
          'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\',',
          'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\',',
          'http://cmed-core.com/api/notification/image/0',
          DateTime.now().millisecondsSinceEpoch),
      NotificationDTO(
          2,
          'Notification Title',
          'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\',',
          'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\',',
          'http://cmed-core.com/api/notification/image/0',
          DateTime.now().millisecondsSinceEpoch),
    ];
    return prescriptions;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveNotificationFile(String path) {
    return get<File?>(path);
  }
}
