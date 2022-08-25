import '../../../data/api_data_provider.dart';

abstract class ITelemedicineDataProvider extends IRemoteDataProvider{
  Future refer(String path,dynamic data);
  Future getFacility(String path);
  Future getCompanies(String path);
}