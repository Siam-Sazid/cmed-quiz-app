import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ExperimentalPage extends StatelessWidget {
  ExperimentalPage({Key? key}) : super(key: key);


  GetStorage storage = GetStorage();
   bool isEnglish = true;

  @override
  Widget build(BuildContext context) {
    isEnglish = storage.read(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED) ?? false;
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
            OutlinedButton(
              onPressed: () => {
                if (!isEnglish){
                  isEnglish = true,
                  Get.updateLocale(const Locale('en', 'US')),
                  storage.write(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED, true),
                }
                else
                  {
                    isEnglish = false,
                    Get.updateLocale(const Locale('bn', 'BD')),
                    storage.write(PrefKey.KEY_IS_ENGLISH_LANGUAGE_SELECTED, false),
                  }
              },
              child:  Text(!isEnglish ?'Change to English':'Change to Bangla'),
            ),
            OutlinedButton(
              onPressed: () {
                Get.changeTheme(
                  Get.isDarkMode ? (Environment.environment?.theme ?? ThemeData.light()) : ThemeData.dark(),
                );
                storage.write(PrefKey.KEY_IS_DARK_THEME, !Get.isDarkMode);
              },
              child: const Text('Change Theme'),
            ),
          ],
        ),
      ),
    );
  }
}
