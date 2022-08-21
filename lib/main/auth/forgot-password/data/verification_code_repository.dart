
import 'package:get/get.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../../login/domain/dto/user_dto.dart';

class VerificationCodeRepository implements IBaseRepository {

  final IDataProvider provider;

  VerificationCodeRepository(this.provider);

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
  Future<Response> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
}