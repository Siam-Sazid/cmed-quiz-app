
import 'package:cmed_user_app_flutter/data/data_provider.dart';

abstract class ISearchRemoteDataProvider extends IDataProvider{
 Future receivePrescriptionFile(String path);
}