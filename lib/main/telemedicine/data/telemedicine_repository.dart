import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/company_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../domain/dto/get_facility_response_dto.dart';
import '../domain/dto/post_refer_response_dto.dart';
import 'i_telemedicine_data_provider.dart';

class TelemedicineRepository extends ITelemedicineRepository{
  final ITelemedicineDataProvider provider;

  TelemedicineRepository(this.provider);

  @override
  Future <List<CompanyDTO>?>getCompanies(String path) async {
    try {
      Response<List<CompanyDTO>?>? response = await provider.getCompanies(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }

  }

  @override
  Future<List<FacilityDTO>?> receiveData(String param) async {
    try{
      Response<GetFacilityResponseDTO?>? response = await provider.receiveData(param);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response.body?.content;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<PostReferResponseDTO?> sendData(String param, data) async {
    try {
      Response<PostReferResponseDTO?>? response = await provider.sendData(param,data);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }

  }
}