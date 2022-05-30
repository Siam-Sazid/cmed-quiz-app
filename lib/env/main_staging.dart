
import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:flutter/material.dart';

import '../api/base_url.dart';


void main() async {
  Staging(CMEDApp(),"CMED (Staging)",BaseUrl.baseStageURL,Colors.blue,Colors.blueAccent);
}

class Staging extends Environment {
  Staging(CMEDApp app,String appName,String baseUrl,MaterialColor primarySwatch,Color primaryAccent) : super(app,appName,baseUrl,primaryAccent,primarySwatch);
}
