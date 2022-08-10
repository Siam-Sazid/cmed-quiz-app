
import 'package:cmed_user_app_flutter/data/data_provider.dart';

import '../../../data/api_data_provider.dart';
import '../../../widget/ads/dto/doctor_info_dto.dart';

abstract class IDoctorInfoRemoteDataProvider extends IRemoteDataProvider{
 Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO);
}