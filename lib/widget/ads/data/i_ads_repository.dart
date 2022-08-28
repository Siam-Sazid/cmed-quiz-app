import '../../../base/base_repositroy.dart';


abstract class  IAdsBaseRepository extends IBaseRepository{
  Future receiveVideoAds(String path);
}
