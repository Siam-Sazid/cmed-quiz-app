import 'package:cmed_user_app_flutter/experiment/experimental_page.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../main/auth/login/presentation/view/login_page.dart';
import '../main/healthscreening/presentation/view/bp_input_page.dart';
import '../main/healthscreening/presentation/view/measurement_selected_options_page.dart';
import '../main/healthscreening/presentation/view/screening_report_home_page.dart';
import '../main/sidemenu/menu_dashboard_page.dart';
import '../prefkey/pref_key.dart';

class AppRoutes{
  GetStorage pref = GetStorage();
  List<GetPage>? getPages (){
    List<GetPage>? list = [];
    list.add( GetPage(name: '/', page: () =>  pref.read(PrefKey.keyIsLoggedIn) ?? false ?const MenuDashboardPage():LoginPage()));
    list.add( GetPage(name: LoginPage.PATH, page: () =>  LoginPage()));
    list.add( GetPage(name: ScreeningReportHomePage.PATH, page: () =>  ScreeningReportHomePage()));
    list.add( GetPage(name: MeasurementSelectedOptionsPage.PATH, page: () =>  MeasurementSelectedOptionsPage()));
    list.add( GetPage(name: BpInputPage.PATH, page: () =>  BpInputPage()));

   return list;
  }
}