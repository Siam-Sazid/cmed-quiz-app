import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../utils/color_util.dart';
import '../utils/text_utils.dart';

class NoDataView extends BaseStatelessWidget {
  String? message;
  String? imagePath;
  double? imageHeight;
  Function? onClick;

  NoDataView({Key? key, this.message,this.imagePath,this.onClick,this.imageHeight}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: InkWell(
          onTap: ()=>{
            if(onClick!=null)onClick!()
          },
          child: Card(
            shadowColor: CMEDColor.primaryColor,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(imagePath??"assets/images/common/no_data_found.svg",height: imageHeight?? 200,),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 8.0),
                    child: Text(message ?? 'message_no_data'.tr,style: CMEDTextUtils.noDataTextStyle,textAlign: TextAlign.center,),
                  ),
                  const SizedBox(height: 12,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
