
import 'package:cmed_user_app_flutter/data/data_provider.dart';

abstract class ILabReportRemoteDataProvider extends IDataProvider{
  Future receiveLabReportFile(String path);
}