import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class LoginPage extends GetView<LoginController> {
  static String PATH = '/login_page';

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.all(10.0),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
               Obx(() =>
               Visibility(
                 visible: controller.isLoading.value,
                child: Container(
                    alignment: Alignment.topCenter,
                    margin: const EdgeInsets.only(top: 20),
                    child: const CircularProgressIndicator()
                ),

              ),
               ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(40))),
                      hintText: "Enter Username",
                      labelText: "Username"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextFormField(
                  obscureText: true,
                  decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(40))),
                      hintText: "Enter Password",
                      labelText: "Password",
                      suffixIcon: Icon(Icons.visibility_off)),
                ),
              ),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 60)
                  ),
                onPressed: () {
                    controller.login("userName", "password");
                 // Get.off(const MenuDashboardPage());
                },
                child: const Text('Login', style: TextStyle(fontSize: 18),),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
