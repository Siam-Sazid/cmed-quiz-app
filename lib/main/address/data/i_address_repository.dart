
import '../../../base/base_repositroy.dart';

abstract class IAddressRepository extends IBaseRepository{
  Stream getDivision(String path);
  Stream getDistrict(String path);
  Stream getUpazilla(String path);
  Stream getUnion(String path);
}