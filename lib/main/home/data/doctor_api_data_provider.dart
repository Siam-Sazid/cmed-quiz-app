import 'package:cmed_user_app_flutter/main/home/domain/dto/doctor_info_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import 'i_doctor_info_remote_data_provider.dart';

class DoctorInfoDataProvider extends GetConnect
    implements IDoctorInfoRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<DoctorInfoDTO>.from(
        list.map((x) => DoctorInfoDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<DoctorInfoDTO>> receiveData(String param) async {
    var doctorInfo= [
      DoctorInfoDTO(
          id: 0,
          name: 'Dr. Raj',
          image: 'https://source.unsplash.com/user/c_v_r/1900x800',
          designation: 'General Physician',
          experience :'10 years experience overall',
          onlineConsultancy:'Online Consultancy 2459',
          serviceCharge:'500tk'
      ),
      DoctorInfoDTO(
          id: 1,
          name: 'Dr. Raj',
          image: 'https://source.unsplash.com/user/c_v_r/1900x800',
          designation: 'General Physician',
          experience :'10 years experience overall',
          onlineConsultancy:'Online Consultancy 2459',
          serviceCharge:'500tk'),
      DoctorInfoDTO(
          id: 2,
          name: 'Dr. Raj',
          image: 'https://source.unsplash.com/user/c_v_r/1900x800',
          designation: 'General Physician',
          experience :'10 years experience overall',
          onlineConsultancy:'Online Consultancy 2459',
          serviceCharge:'500tk'),
    ];
    return doctorInfo;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
  @override
  Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO) {
    throw UnimplementedError();
  }

}
