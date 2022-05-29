import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {

  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text(Environment.environment?.appName ??  ""),
    ),
  );
  }
}
