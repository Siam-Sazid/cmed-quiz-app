import 'package:cmed_user_app_flutter/data/local_data_provider.dart';

abstract class ILabReportRemoteDataProvider extends ILocalDataProvider {
  Future receiveLabReportFile(String path);
}
