import 'package:get_storage/get_storage.dart';

import '../../../data/api_data_provider.dart';

abstract class IAddressDataProvider extends IRemoteDataProvider{
  GetStorage localStorage = GetStorage();
  Stream getDivision(String path);
  Stream getDistrict(String path);
  Stream getUpazilla(String path);
  Stream getUnion(String path);
}