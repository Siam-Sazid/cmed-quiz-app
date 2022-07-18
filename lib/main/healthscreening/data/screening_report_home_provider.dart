import 'package:get/get_connect/connect.dart';
import '../../../data/api_data_provider.dart';
import '../../../env/environment.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class ScreeningReportHomeProvider extends GetConnect implements IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder =
        (list) => List<UserDTO>.from(list.map((x) => UserDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future receiveData(String param) {
    throw UnimplementedError();
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
}
