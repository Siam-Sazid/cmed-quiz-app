import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';

class HomeRepository extends IBaseRepository {
  final IDataProvider provider;
  HomeRepository(this.provider);

  @override
  Future<LoggedUserDTO?> receiveData(String param) async {
    var data = provider.receiveData(param);
    return data.then((user) => user);
  }

  @override
  Future sendData(param, data) {
    throw UnimplementedError();
  }
}
