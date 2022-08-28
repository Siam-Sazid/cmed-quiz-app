import '../../../base/base_repositroy.dart';
abstract class ITelemedicineRepository extends IBaseRepository{
  Future getCompanies(String path);
}
