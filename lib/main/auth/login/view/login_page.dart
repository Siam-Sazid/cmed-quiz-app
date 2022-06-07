import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../sidemenu/menu_dashboard_page.dart';

class LoginPage extends StatelessWidget {

  static String PATH = '/login_page';

GetStorage getStorage =  GetStorage();
   LoginPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Environment.environment?.appName ?? ""),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'greeting'.tr,
              style: Theme.of(context).textTheme.headline4,
            ),
            ElevatedButton(
              style: TextButton.styleFrom(
                primary: Colors.blue,
                onSurface: Colors.red,
              ),
              onPressed:(){
                getStorage.write(PrefKey.KEY_IS_LOGGED_IN, true);
                Get.off(const MenuDashboardPage());
              },
              child: const Text('Login'),
            )
          ],
        ),
      ),
    );
  }
}
