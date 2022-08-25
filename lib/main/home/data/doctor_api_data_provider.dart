import '../../../widget/ads/dto/doctor_info_dto.dart';
import 'i_doctor_info_remote_data_provider.dart';

class DoctorInfoDataProvider extends IDoctorInfoRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((list) =>  DoctorInfoDTO.listFromJson(list));
  }

  @override
  Future<List<DoctorInfoDTO>> receiveData(String param) async {
    var doctorInfo= [
      DoctorInfoDTO(
          id: 1,
          name: 'Dr. Raj',
          training: 'MBBS,FCPS',
          image: 'https://source.unsplash.com/user/c_v_r/1900x800',
          designation: 'General Physician',
          institutionName: 'BSMMU',
          bmdcNo: 'A-11290',
          experience :'10 years experience overall',
          onlineConsultancy:'Online Consultancy 2459',
          serviceCharge:'500tk'),
      DoctorInfoDTO(
          id: 2,
          name: 'Dr. Raj',
          training: 'MBBS,FCPS',
          image: 'https://source.unsplash.com/user/c_v_r/1900x800',
          designation: 'General Physician',
          institutionName: 'BSMMU',
          bmdcNo: 'A-11290',
          experience :'10 years experience overall',
          onlineConsultancy:'Online Consultancy 2459',
          serviceCharge:'500tk'),
    ];
    return doctorInfo;
  }

  @override
  Future sendData(String param,data) {
    throw UnimplementedError();
  }
  @override
  Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO) {
    throw UnimplementedError();
  }

}
