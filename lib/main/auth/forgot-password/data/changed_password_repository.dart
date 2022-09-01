import 'package:get/get.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';

class ChangedPasswordRepository implements IBaseRepository {
  final IDataProvider provider;

  ChangedPasswordRepository(this.provider);

  @override
  Future<void> receiveData(String param) async {
    return;
  }

  @override
  Future<bool> sendData(String param, dynamic data) async {
    final Response<dynamic> response = await provider.sendData(param, data);
    return response.isOk;
  }
}
