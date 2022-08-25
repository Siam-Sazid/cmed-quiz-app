import 'package:cmed_user_app_flutter/widget/ads/dto/get_available_doctors_ads_response_dto.dart';

import '../../../widget/ads/dto/doctor_info_dto.dart';
import 'i_ads_data_provider.dart';

class AdsDataProvider extends IAdsRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  GetAvailableDoctorResponseDTO.fromJson(data));
  }

  @override
  Future<GetAvailableDoctorResponseDTO?> receiveData(String path) async {
    initDecoder((data) =>  GetAvailableDoctorResponseDTO.fromJson(data));
  return await getDataWithAuthorization<GetAvailableDoctorResponseDTO>(path);
  }

  @override
  Future sendData(String param,data) {
    throw UnimplementedError();
  }

  @override
  Future receiveVideoAds(String path) {
    // TODO: implement receiveVideoAds
    throw UnimplementedError();
  }

}
