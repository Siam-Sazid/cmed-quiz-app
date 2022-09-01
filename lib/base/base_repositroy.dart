
abstract class  IBaseRepository{
  Future receiveData(String param);
  Future sendData(String param, dynamic data);
}