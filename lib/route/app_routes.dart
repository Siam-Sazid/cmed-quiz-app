import 'package:cmed_user_app_flutter/experiment/experimental_page.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/health_record_home_page.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../main/auth/login/presentation/view/login_page.dart';
import '../main/healthrecord/presentation/view/prescription_list.dart';
import '../main/sidemenu/menu_dashboard_page.dart';
import '../prefkey/pref_key.dart';

class AppRoutes{
  GetStorage pref = GetStorage();
  List<GetPage>? getPages (){
    List<GetPage>? list = [];
    list.add( GetPage(name: '/', page: () =>  pref.read(PrefKey.keyIsLoggedIn) ?? false ?const MenuDashboardPage():LoginPage()));
    list.add( GetPage(name: LoginPage.PATH, page: () =>  LoginPage()));
    list.add( GetPage(name: HealthRecordHomePage.PATH, page: () => HealthRecordHomePage()));
    list.add( GetPage(name: PrescriptionList.PATH, page: () => PrescriptionList()));
   return list;
  }
}