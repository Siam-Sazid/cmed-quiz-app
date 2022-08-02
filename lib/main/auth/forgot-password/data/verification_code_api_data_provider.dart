import 'package:get/get_connect/connect.dart';
import '../../../../data/api_data_provider.dart';
import '../../login/domain/dto/user_dto.dart';

class VerificationCodeDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  List<LoggedUserDTO>.from(data.map((x) => LoggedUserDTO.fromJson(x))));
  }

  @override
  Future<Response<List<LoggedUserDTO>?>> receiveData(String path) => get<List<LoggedUserDTO>?>(path);

  @override
  Future<Response<LoggedUserDTO>> sendData(data, String path) => post(path, data);
}