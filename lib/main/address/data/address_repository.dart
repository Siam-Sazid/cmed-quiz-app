import 'package:cmed_user_app_flutter/main/address/data/i_address_data_provider.dart';
import 'package:cmed_user_app_flutter/main/address/data/i_address_repository.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/address_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/response/get_district_response_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/response/get_division_response_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/response/get_thana_response_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/response/get_union_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressRepository extends IAddressRepository {
  final IAddressDataProvider provider;

  AddressRepository(this.provider);

  @override
  Future<List<District>?> getDistrict(String path) async {
    try {
      Response<GetDistrictResponseDTO?>? response = await provider.getDistrict(path);
      if (response == null || response.status.hasError) return null;
      return response.body?.content;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<List<Division>?> getDivision(String path) async {
    try {
      Response<GetDivisionResponseDTO?>? response = await provider.getDivision(path);
      if (response == null || response.status.hasError) return null;
      return response.body?.content;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<List<Union>?> getUnion(String path) async {
    try {
      Response<GetUnionResponseDTO?>? response = await provider.getUnion(path);
      if (response == null || response.status.hasError) return null;
      return response.body?.content;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<List<Upazila>?> getUpazilla(String path) async {
    try {
      Response<GetThanaResponseDTO?>? response = await provider.getUpazilla(path);
      if (response == null || response.status.hasError) return null;
      return response.body?.content;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<Address?> receiveData(String path) async {
    try {
      Response<Address?>? response = await provider.receiveData(path);
      return response?.body;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<Address?> sendData(String path, data) async{
    try {
      Response<Address?>? response = await provider.sendData(path,data);
      return response?.body;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<Address?> update(String path, data) async {
    try {
      Response<Address?>? response = await provider.update(path,data);
      return response?.body;
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }
}
