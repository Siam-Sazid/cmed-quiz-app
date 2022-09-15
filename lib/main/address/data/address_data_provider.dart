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

class AddressDataProvider extends IAddressDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => Address.fromJson(data));
  }

  @override
  Future<Response<GetDistrictResponseDTO?>?> getDistrict(String path) async {
    initDecoder((data) => GetDistrictResponseDTO.fromJson(data));
    return await getDataWithAuthorization<GetDistrictResponseDTO?>(path);
  }

  @override
  Future<Response<GetDivisionResponseDTO?>?> getDivision(String path) async {
    initDecoder((data) => GetDivisionResponseDTO.fromJson(data));
    return await getDataWithAuthorization<GetDivisionResponseDTO?>(path);
  }

  @override
  Future<Response<GetUnionResponseDTO?>?> getUnion(String path) async {
    initDecoder((data) => GetUnionResponseDTO.fromJson(data));
    return await getDataWithAuthorization<GetUnionResponseDTO?>(path);
  }

  @override
  Future<Response<GetThanaResponseDTO?>?> getUpazilla(String path) async {
    initDecoder((data) => GetThanaResponseDTO.fromJson(data));
    return await getDataWithAuthorization<GetThanaResponseDTO?>(path);
  }

  @override
  Future<Response<Address?>?> receiveData(String path) async {
    initDecoder((data) => Address.fromJson(data));
    return await getDataWithAuthorization<Address?>(path);
  }

  @override
  Future<Response<Address?>?> sendData(String path, data) async {
    initDecoder((data) => Address.fromJson(data));
    // var r =  await postDataWithAuthorization<dynamic>(path, data);
    // debugPrint("r:$r");
    // return r;
    return await postDataWithAuthorization<Address?>(path, data);
  }

  @override
  Future<Response<Address?>?> update(String path, data) async{
    initDecoder((data) => Address.fromJson(data));
    // var r =  await patchDataWithAuthorization<dynamic>(path,data: data);
    // debugPrint("r:$r");
    // return r;
   return await patchDataWithAuthorization<Address?>(path,data: data);
  }
}
