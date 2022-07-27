import 'package:flutter/material.dart';
import '../../utils/color_util.dart';
import 'dto/doctor_info_dto.dart';
class AvailableDoctorAds extends StatelessWidget {
  DoctorInfoDTO item;
  Function? onClickAction;

  AvailableDoctorAds(this.item, {Key? key,this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 236,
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
            padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 4,
                ),
                ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(item.image ?? '', fit: BoxFit.cover,height: 100.0,)),
                const SizedBox(
                  height: 8,
                ),
                Text(
                    item.name ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style:
                    const TextStyle(fontSize: 14, color: CMEDColor.blackColor,fontWeight: FontWeight.bold,)),
                const SizedBox(
                  height: 2,
                ),
                Text(item.designation
                    ?? "",
                  style:
                  const TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                ),
                const SizedBox(
                  height: 2,
                ),
                Text(item.experience
                    ?? "",
                  style:
                  const TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                ),
                const SizedBox(
                  height: 2,
                ),
                Text(item.onlineConsultancy
                    ?? "",
                  style:
                  const TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                ),

                Row(
                  children: [
                    const Text('Service charged:',
                      style:
                      TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                    ),
                    const SizedBox(width: 4,),
                    Expanded(
                      child: Text(item.serviceCharge
                          ?? "",
                        style:
                        const TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
