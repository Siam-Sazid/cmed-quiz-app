

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../../../auth/login/domain/dto/user_dto.dart';

class ScreeningReportHomeRepository implements IBaseRepository {

  final IDataProvider provider;

  ScreeningReportHomeRepository(this.provider);

  @override
  Future<List<LoggedUserDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    if (response.status.hasError) {
      return null;
    } else {
      return response.body;
    }
  }

  @override
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
}