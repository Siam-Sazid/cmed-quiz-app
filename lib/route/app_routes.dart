import 'package:get/get.dart';

import '../main/auth/view/login_page.dart';

class AppRoutes{
  List<GetPage>? getPages (){
    List<GetPage>? list = [];
    list.add( GetPage(name: '/', page: () => const LoginPage()));
   return list;
  }
}