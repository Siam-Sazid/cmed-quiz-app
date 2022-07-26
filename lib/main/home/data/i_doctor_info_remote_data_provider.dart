
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/home/domain/dto/doctor_info_dto.dart';

abstract class IDoctorInfoRemoteDataProvider extends IDataProvider{
 Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO);
}