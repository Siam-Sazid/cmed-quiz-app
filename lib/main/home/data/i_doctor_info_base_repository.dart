import '../../../base/base_repositroy.dart';
import '../../../widget/ads/dto/doctor_info_dto.dart';


abstract class  IDoctorInfoBaseRepository extends IBaseRepository{
  Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO);
}
