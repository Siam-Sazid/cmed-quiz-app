import 'package:cmed_user_app_flutter/main/home/domain/dto/doctor_info_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../utils/color_util.dart';
import '../../../search/domain/dto/search_dto.dart';

class ItemDoctorCard extends StatelessWidget {
 DoctorInfoDTO item;
 Function? onClickAction;

  ItemDoctorCard(this.item, {Key? key,this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 215,
      height: 270,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        shadowColor: CMEDColor.primaryColor,
        child: InkWell(
          splashColor: CMEDColor.accentBackgroundColor,
          onTap: (){
            if(onClickAction!=null) {
              onClickAction!();
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0,vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 4,
                ),
                // SvgPicture.asset(
                //     width: 48,
                //     widget.asset ?? "assets/images/home/home_payment.svg",
                //
                //
                //   semanticsLabel: widget.label ?? "label"),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(item.image ?? '', fit: BoxFit.cover,height: 100.0,)),
                const SizedBox(
                  height: 8,
                ),
                Row(
                  children: [
                    Text(
                        item.name ?? "",
                        style:
                            const TextStyle(fontSize: 14, color: CMEDColor.blackColor,fontWeight: FontWeight.bold,)),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                Row(
                  children: [
                    Text(item.designation
                        ?? "",
                        style:
                        const TextStyle(fontSize: 12, color: CMEDColor.blackColor),
                     ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                Row(
                  children: [
                    Text(item.experience
                        ?? "",
                        style:
                        const TextStyle(fontSize: 12, color: CMEDColor.blackColor),
                     ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                Row(
                  children: [
                    Text(item.onlineConsultancy
                        ?? "",
                        style:
                        const TextStyle(fontSize: 12, color: CMEDColor.blackColor),
                     ),
                  ],
                ),
                const SizedBox(
                  height: 4,
                ),
                Expanded(
                  child: Row(
                    children: [
                      const Text('Service charged:',
                        style:
                        TextStyle(fontSize: 12, color: CMEDColor.blackColor),
                      ),
                      Text(item.serviceCharge
                          ?? "",
                          style:
                          const TextStyle(fontSize: 12, color: CMEDColor.blackColor),
                       ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
