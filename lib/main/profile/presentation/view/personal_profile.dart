import 'package:flutter/material.dart';
class PersonalProfilePage extends StatelessWidget {
   PersonalProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellowAccent,
      child: const Center(child: Text('Personal'),),
    );
  }
}
