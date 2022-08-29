import 'package:cmed_user_app_flutter/main/address/data/i_address_data_provider.dart';
import 'package:cmed_user_app_flutter/main/address/data/i_address_repository.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/address_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressRepository extends IAddressRepository{
  final IAddressDataProvider provider;

  AddressRepository(this.provider);

  @override
  Stream<List<District>?> getDistrict(String path) async*{
  }

  @override
  Stream<List<Division>?> getDivision(String path) {
    throw UnimplementedError();
  }

  @override
  Stream<List<Union>?> getUnion(String path) {
    throw UnimplementedError();
  }

  @override
  Stream <List<Upazila>?> getUpazilla(String path) {
    throw UnimplementedError();
  }

  @override
  Future<Address?> receiveData(String param) async {
    try{
      Response<Address?>? response = await provider.receiveData(param);
      return response?.body;
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future sendData(String param, data) {
    throw UnimplementedError();
  }

}