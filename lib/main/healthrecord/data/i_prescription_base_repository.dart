import '../../../base/base_repositroy.dart';

abstract class  IPrescriptionBaseRepository extends IBaseRepository{
  Future receivePrescriptionFile(String path);
}
