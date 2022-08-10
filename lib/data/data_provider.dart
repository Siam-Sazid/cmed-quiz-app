abstract class IDataProvider{
  Future receiveData(String path);
  Future sendData(dynamic data,String param);
}