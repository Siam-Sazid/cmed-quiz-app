import 'package:cmed_user_app_flutter/data/local_data_provider.dart';

abstract class IPrescriptionRemoteDataProvider extends ILocalDataProvider {
  Future receivePrescriptionFile(String path);
}
