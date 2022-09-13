import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:get/get.dart';
import '../../../../base/base_controller.dart';
import '../../../profile/presentation/view/personal_profile_page.dart';
import '../../data/i_address_repository.dart';
import '../../domain/dto/address_dto.dart';
import '../../domain/dto/union_dto.dart';

class AddressDetailsController extends IBaseController {
  final IAddressRepository repository;

  AddressDetailsController({required this.repository});

  dynamic argumentData = Get.arguments;
  var address = Address().obs;
  var division = Division().obs;
  var district = District().obs;
  var thana = Upazila().obs;
  var union = Union().obs;

  List<Division> divisionList = [];
  List<District> districtList = [];
  List<Upazila> upazilaList = [];
  List<Union> unionList = [];

  @override
  void onInit() {
    super.onInit();
    initInitialValue();
    getDivision();
    getDistrictByDivision();
    getThanaByDistrict();
    getUnionByThana();
  }

  void initInitialValue(){
    address.value = argumentData[KEY_ADDRESS] ?? Address();
    division.value = address.value.addressDetails?.division?? Division();
    district.value = address.value.addressDetails?.district?? District();
    thana.value = address.value.addressDetails?.upazila?? Upazila();
    union.value = address.value.addressDetails?.union?? Union();
  }

  getDivision() {
    repository.getDivision(AllUrl.getDivisionUrl(ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value) => {
      if(value!=null && value is List<Division>){
        divisionList.clear(),
        divisionList=value,
      }
    });
  }

  getDistrictByDivision() {
    String url = AllUrl.getDistrictUrl(ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    repository.getDistrict(url).then((value) => {
      if(value!=null && value is List<District>){
        districtList.clear(),
        districtList=value,
      }
    });
  }


  getThanaByDistrict() {
    String url = AllUrl.getThanaUrl(ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    if(district.value.id != null){
      url = AllUrl.getThanaUrlByDistict(district.value.id!,ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    }
    repository.getUpazilla(url).then((value) => {
      if(value!=null && value is List<Upazila>){
        upazilaList.clear(),
        upazilaList=value,
      }
    });
  }

  getUnionByThana() {
    String url = AllUrl.getUnionsUrl(ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    if(thana.value.id != null){
      url = AllUrl.getUnionsByThanaUrl(thana.value.id!,ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE_MEDIUM);
    }
    repository.getUnion(url).then((value) => {
      if(value!=null && value is List<Union>){
        unionList.clear(),
        unionList=value,
      }
    });
  }
}
