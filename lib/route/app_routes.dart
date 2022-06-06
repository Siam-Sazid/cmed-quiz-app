import 'package:cmed_user_app_flutter/experiment/experimental_page.dart';
import 'package:get/get.dart';

import '../main/auth/view/login_page.dart';
import '../main/sidemenu/side_menu_page.dart';

class AppRoutes{
  List<GetPage>? getPages (){
    List<GetPage>? list = [];
    list.add( GetPage(name: '/', page: () =>  const SideMenuPage()));
    list.add( GetPage(name: LoginPage.PATH, page: () =>  LoginPage()));
   return list;
  }
}