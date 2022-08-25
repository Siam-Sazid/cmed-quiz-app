import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_data_provider.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/get_facility_response_dto.dart';

class TelemedicineDataProvider extends ITelemedicineDataProvider{
  @override
  void onInit() {
    initDecoder((data) =>  GetFacilityResponseDTO.fromJson(data));
    super.onInit();
  }
  @override
  Future getCompanies(String path) {
    throw UnimplementedError();
  }

  @override
  Future getFacility(String path) {
    // TODO: implement getFacility
    throw UnimplementedError();
  }

  @override
  Future receiveData(String path) {
    // TODO: implement receiveData
    throw UnimplementedError();
  }

  @override
  Future refer(String path, data) {
    // TODO: implement refer
    throw UnimplementedError();
  }

  @override
  Future sendData(String param, data) {
    // TODO: implement sendData
    throw UnimplementedError();
  }
}