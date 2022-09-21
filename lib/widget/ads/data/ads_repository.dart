import 'package:cmed_user_app_flutter/enum/designation_enum.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/i_ads_data_provider.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/i_ads_repository.dart';
import 'package:cmed_user_app_flutter/widget/ads/dto/get_available_doctors_ads_response_dto.dart';
import 'package:cmed_user_app_flutter/widget/ads/dto/get_video_ads_response_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../utils/date_utils.dart';
import '../../../widget/ads/dto/doctor_info_dto.dart';
import '../dto/cmed_add_dto.dart';

class AdsRepository implements IAdsBaseRepository {
  final IAdsRemoteDataProvider provider;

  AdsRepository(this.provider);

  @override
  Future<List<DoctorInfoDTO>?> receiveData(String param) async {
    try{
      Response<GetAvailableDoctorResponseDTO?>? response = await provider.receiveData(param);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        List<DoctorInfoDTO>? items = response.body?.content;
        if(items != null && items.isNotEmpty)
          {
            for (DoctorInfoDTO i in items){
              i.designation = DesignationEnum.getEnumValueByName(i.designation);
              i.experience = "${CustomDateUtils.getYearFromLong(i.careerStartDate)} years experience overall";
            }
          }
        return items;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<void> sendData(String param, dynamic data) async {

  }

  @override
  Future<List<CmedAddDTO>?> receiveVideoAds(String path)async {
    try {
      Response<GetVideoAdsResponseDTO?>? response = await provider.receiveVideoAds(path);
      if (response == null ||response.status.hasError ) return null;
      return response.body?.content;
    }catch (e){
      debugPrint("e$e");
      return null;
    }
  }
}
