
abstract class  IBaseRepository{
  Future receiveData(String path);
  Future sendData(String path, dynamic data);
}