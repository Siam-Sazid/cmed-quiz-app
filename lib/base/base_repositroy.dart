
abstract class  IBaseRepository <T>{
  Future<T?> receiveData();
  Future<T> sendData(T);
}