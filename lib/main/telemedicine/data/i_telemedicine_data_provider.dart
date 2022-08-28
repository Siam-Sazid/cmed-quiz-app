import '../../../data/api_data_provider.dart';

abstract class ITelemedicineDataProvider extends IRemoteDataProvider{
  Future getCompanies(String path);
}