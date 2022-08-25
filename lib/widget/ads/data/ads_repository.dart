import 'package:cmed_user_app_flutter/widget/ads/data/i_ads_data_provider.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/i_ads_repository.dart';
import 'package:cmed_user_app_flutter/widget/ads/dto/get_available_doctors_ads_response_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../utils/date_utils.dart';
import '../../../widget/ads/dto/doctor_info_dto.dart';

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
  Future receiveVideoAds(String path) {
    // TODO: implement receiveVideoAds
    throw UnimplementedError();
  }
}
