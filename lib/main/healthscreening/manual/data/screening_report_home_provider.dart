

import '../../../../data/api_data_provider.dart';
import '../../../auth/login/domain/dto/user_dto.dart';

class ScreeningReportHomeProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  List<LoggedUserDTO>.from(data.map((x) => LoggedUserDTO.fromJson(x))));
  }

  @override
  Future receiveData(String param) {
    throw UnimplementedError();
  }

  @override
  Future sendData(String param,data) {
    throw UnimplementedError();
  }
}
