
import 'package:cmed_user_app_flutter/data/data_provider.dart';

abstract class IPrescriptionRemoteDataProvider extends IDataProvider{
  Future receivePrescriptionFile(String path);
}