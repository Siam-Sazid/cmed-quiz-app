import 'package:flutter/material.dart';

class ItemHealthRecordHome extends StatefulWidget {
  String? title;
  String? subTitle;
  String? asset;
  Function? onClickAction;

  ItemHealthRecordHome(this.title, this.asset,
      {Key? key, this.subTitle, this.onClickAction})
      : super(key: key);

  @override
  State<ItemHealthRecordHome> createState() => _ItemHealthRecordHomeState();
}

class _ItemHealthRecordHomeState extends State<ItemHealthRecordHome> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
