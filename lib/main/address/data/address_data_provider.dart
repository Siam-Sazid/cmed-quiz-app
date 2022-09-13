import 'package:cmed_user_app_flutter/main/address/data/i_address_data_provider.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/address_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/response/get_union_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../domain/response/get_district_response_dto.dart';
import '../domain/response/get_division_response_dto.dart';
import '../domain/response/get_thana_response_dto.dart';

class AddressDataProvider extends IAddressDataProvider{

  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => Address.fromJson(data));
  }

  @override
  Future<Response<GetDistrictResponseDTO?>?> getDistrict(String path) async{
    initDecoder((data) => GetDistrictResponseDTO.fromJson(data));
    final Response<GetDistrictResponseDTO?>? response = await getDataWithAuthorization<GetDistrictResponseDTO?>(path);
    return response;
  }

  @override
  Future<Response<GetDivisionResponseDTO?>?> getDivision(String path) async {
    initDecoder((data) => GetDivisionResponseDTO.fromJson(data));
    final Response<GetDivisionResponseDTO?>? response = await getDataWithAuthorization<GetDivisionResponseDTO?>(path);
    return response;
  }

  @override
  Future<Response<GetUnionResponseDTO?>?> getUnion(String path) async {
    initDecoder((data) => GetUnionResponseDTO.fromJson(data));
    final Response<GetUnionResponseDTO?>? response = await getDataWithAuthorization<GetUnionResponseDTO?>(path);
    return response;
  }

  @override
  Future <Response<GetThanaResponseDTO?>?> getUpazilla(String path) async {
    initDecoder((data) => GetThanaResponseDTO.fromJson(data));
    final Response<GetThanaResponseDTO?>? response = await getDataWithAuthorization<GetThanaResponseDTO?>(path);
    return response;
  }

  @override
  Future<Response<Address?>?> receiveData(String path) async {
    initDecoder((data) => Address.fromJson(data));
    return  await getDataWithAuthorization<Address?>(path);
  }

  @override
  Future sendData(String param, data) {
    throw UnimplementedError();
  }
}