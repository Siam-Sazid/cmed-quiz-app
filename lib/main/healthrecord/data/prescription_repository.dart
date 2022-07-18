import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';

import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class PrescriptionRepository implements IBaseRepository {

  final IDataProvider provider;

  PrescriptionRepository(this.provider);

  @override
  Future<List<PrescriptionDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
  }

  @override
  Future<UserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
}