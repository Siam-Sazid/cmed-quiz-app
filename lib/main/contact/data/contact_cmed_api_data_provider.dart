
import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/contact/domain/dto/feedback_dto.dart';
import 'package:get/get.dart';

class ContactCMEDDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
   initDecoder((data) => data);
  }

  @override
  Future receiveData(String param) async {
    return UnimplementedError();
  }

  @override
  Future <Response<FeedbackDTO?>?>sendData(String path,body) async {
    initDecoder((data) => FeedbackDTO.fromJson(data));
    Response<FeedbackDTO?>? response = await postDataWithAuthorization<FeedbackDTO>(path, body);
    return response;
  }

  Future <Response<FeedbackDTO?>?>sendDataWithoutLogin(String path,body) async {
    initDecoder((data) => FeedbackDTO.fromJson(data));
    Response<FeedbackDTO?>? response = await postData<FeedbackDTO>(path, body);
    return response;
  }

}
