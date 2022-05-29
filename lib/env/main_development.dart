
import 'package:cmed_user_app_flutter/core/cmed_app.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';

import '../api/base_url.dart';


void main() async {
  Development(CMEDApp(),"CMED (D)",BaseUrl.baseDevURL);
}

class Development extends Environment {
  Development(CMEDApp app,String appName,String baseUrl) : super(app,appName,baseUrl);
}
