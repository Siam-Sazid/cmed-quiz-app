import '../../../base/base_repositroy.dart';

abstract class ITelemedicineRepository extends IBaseRepository{
  Future refer(String path,dynamic data);
  Future getFacility(String path);
  Future getCompanies(String path);
}
