
import '../../../base/base_repositroy.dart';

abstract class IAddressRepository extends IBaseRepository{
  Future getDivision(String path);
  Future getDistrict(String path);
  Future getUpazilla(String path);
  Future getUnion(String path);
  Future update(String path, dynamic data);
}