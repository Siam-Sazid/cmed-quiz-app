import 'package:cmed_user_app_flutter/experiment/experimental_page.dart';
import 'package:get/get.dart';

import '../main/auth/view/login_page.dart';

class AppRoutes{
  List<GetPage>? getPages (){
    List<GetPage>? list = [];
    list.add( GetPage(name: '/', page: () =>  ExperimentalPage()));
    list.add( GetPage(name: LoginPage.PATH, page: () =>  LoginPage()));
   return list;
  }
}