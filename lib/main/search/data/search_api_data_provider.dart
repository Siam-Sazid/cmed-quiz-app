import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/main/search/data/i_search_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';

class SearchDataProvider extends GetConnect
    implements ISearchRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<SearchDTO>.from(
        list.map((x) => SearchDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<SearchDTO>> receiveData(String param) async {
    var search = [
      SearchDTO(
          id: 0,
          name: 'Susastho Seba Kendro 1',
          address: 'House# 1, Block# F, Banasree Rampura, Dhaka '),
      SearchDTO(
        id: 1,
        name: 'Susastho Seba Kendro 2',
        address: 'House# 1, Block# F, Banasree Rampura, Dhaka'),
    ];
    return search;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future receivePrescriptionFile(String path) {
    // TODO: implement receivePrescriptionFile
    throw UnimplementedError();
  }

}
