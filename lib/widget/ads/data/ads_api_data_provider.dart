import 'package:cmed_user_app_flutter/widget/ads/dto/get_available_doctors_ads_response_dto.dart';
import 'package:cmed_user_app_flutter/widget/ads/dto/get_video_ads_response_dto.dart';
import 'package:get/get.dart';
import 'i_ads_data_provider.dart';

class AdsDataProvider extends IAdsRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  GetAvailableDoctorResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetAvailableDoctorResponseDTO?>> receiveData(String path) async {
    initDecoder((data) =>  GetAvailableDoctorResponseDTO.fromJson(data));
  return await getDataWithAuthorization<GetAvailableDoctorResponseDTO?>(path);
  }

  @override
  Future sendData(String param,data) {
    throw UnimplementedError();
  }

  @override
  Future<Response<GetVideoAdsResponseDTO?>> receiveVideoAds(String path) async {
    initDecoder((data) =>  GetVideoAdsResponseDTO.fromJson(data));
    return await getDataWithAuthorization<GetVideoAdsResponseDTO?>(path);
  }

}
