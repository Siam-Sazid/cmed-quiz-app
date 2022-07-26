import 'dart:io';

import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../domain/dto/faq_dto.dart';
import 'i_faq_remote_data_provider.dart';

class FaqDataProvider extends GetConnect
    implements IFaqRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<FaqDTO>.from(
        list.map((x) => FaqDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<FaqDTO>> receiveData(String param) async {
    var prescriptions = [
      FaqDTO(
          0,
          'Faq Question',
          'Faq Answer'),
    ];
    return prescriptions;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveFaqFile(String path) {
    return get<File?>(path);
  }
}
