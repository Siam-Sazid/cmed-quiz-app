import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/i_ads_repository.dart';
import 'package:cmed_user_app_flutter/widget/ads/dto/cmed_add_dto.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';

class HealthRecordController extends IBaseController {
  var cmedAddList = [].obs;
  final IAdsBaseRepository repository;

  HealthRecordController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    _getCmedVideoAds();
  }

  _getCmedVideoAds() {
    if (isLoading.isTrue) return;
     isLoading.value = true;
     repository.receiveVideoAds(AllUrl.getCmedVideoAdsListUrl(ApiConstant.DEFAULT_PAGE_NUMBER,ApiConstant.PAGE_SIZE)).then((value) {
      isLoading.value = false;
      if(value!=null && value is List<CmedAddDTO>) {
        cmedAddList.clear();
        cmedAddList.value = value;
      }
    });
  }
}
