import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import '../utils/color_util.dart';

class CMEDDropdownItemView extends BaseStatelessWidget {

  String title;
  Function onItemClick;
  CMEDDropdownItemView(this.title,this.onItemClick,{Key? key, }):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.accentBackgroundColor,
      height: 48,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            splashColor: CMEDColor.accentBackgroundColor,
            onTap: () {
              onItemClick();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 2),
                    child: Text(title, style: const TextStyle(color: CMEDColor.datePickerTextColor, fontSize: 14, fontWeight: FontWeight.normal)),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 2),
                    child: Icon(
                      Icons.arrow_drop_down,
                      color: CMEDColor.primaryColor,
                      size: 18,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}


