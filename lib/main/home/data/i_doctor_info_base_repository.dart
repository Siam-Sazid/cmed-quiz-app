import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';

import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/doctor_info_dto.dart';

abstract class  IDoctorInfoBaseRepository extends IBaseRepository{
  Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO);
}
