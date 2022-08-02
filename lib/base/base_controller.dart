import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

abstract class IBaseController extends GetxController {
  GetStorage getStorage = GetStorage();
  var isLoading =  false.obs;
  var isSuccess =  false.obs;
  var isLoggedIn = false.obs;

}