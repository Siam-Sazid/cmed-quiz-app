abstract class IDataProvider{
  Future receiveData(String path);
  Future sendData(String param, dynamic data);
}