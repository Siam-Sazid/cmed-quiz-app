import 'dart:io';

import 'package:get/get_connect/connect.dart';

import '../../../../env/environment.dart';
import 'i_contact_cmed_remote_data_provider.dart';

class ContactCMEDDataProvider extends GetConnect
    implements IContactCMEDRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    // httpClient.defaultDecoder = (list) => List<ContactCMEDDTO>.from(list.map((x) => ContactCMEDDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future receiveData(String param) async {
    return UnimplementedError();
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveContactCMEDFile(String path) {
    return get<File?>(path);
  }
}
