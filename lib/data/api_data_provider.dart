
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:get/get.dart';
import '../env/environment.dart';

abstract class IRemoteDataProvider extends GetConnect implements IDataProvider{

  void initDecoder(Decoder? defaultDecoder,{String? accessToken}){
    httpClient.defaultDecoder = defaultDecoder;
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }
}