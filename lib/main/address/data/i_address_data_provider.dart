import 'package:get_storage/get_storage.dart';

import '../../../data/api_data_provider.dart';

abstract class IAddressDataProvider extends IRemoteDataProvider{
  GetStorage localStorage = GetStorage();
  Future getDivision(String path);
  Future getDistrict(String path);
  Future getUpazilla(String path);
  Future getUnion(String path);
  Future update(String path, dynamic data);
}