
abstract class IRemoteDataProvider{
  Future receiveData(String path);
  Future sendData(dynamic data,String path);
}