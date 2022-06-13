import 'package:get/get_connect/http/src/response/response.dart';

abstract class IRemoteDataProvider<T>{
  Future<Response<T>> receiveData(String path);
  Future<Response<T>> sendData(T data,String path);
}