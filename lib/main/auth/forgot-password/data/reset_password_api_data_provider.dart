import 'package:get/get_connect/connect.dart';
import '../../../../data/api_data_provider.dart';
import '../../login/domain/dto/user_dto.dart';

class ResetPasswordDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  data);
  }

  @override
  Future<Response<void>> receiveData(String path) => get(path);

  @override
  Future<Response<dynamic>> sendData(String path,data) async {
    initDecoder((data) => data);
   return postData<dynamic>(path,null);
  }
}