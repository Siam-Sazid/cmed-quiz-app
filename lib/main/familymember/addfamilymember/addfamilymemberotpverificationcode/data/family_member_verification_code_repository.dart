
import '../../../../../base/base_repositroy.dart';
import '../../../../../data/data_provider.dart';

class FamilyMemberVerificationCodeRepository implements IBaseRepository {

  final IDataProvider provider;

  FamilyMemberVerificationCodeRepository(this.provider);

  @override
  Future<dynamic> receiveData(String param)  async {


  }

  @override
  Future<dynamic> sendData(String param,dynamic data) async {

  }
}