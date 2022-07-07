abstract class IDataProvider{
  Future receiveData(String param);
  Future sendData(dynamic data,String param);
}