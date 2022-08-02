
import 'package:cmed_user_app_flutter/data/data_provider.dart';

abstract class IHealthRecordRemoteDataProvider extends IDataProvider{
  Future receiveCmedAdds(String path);
}