import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../utils/color_util.dart';
import 'dto/doctor_info_dto.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AvailableDoctorAds extends StatelessWidget {
  DoctorInfoDTO item;
  Function? onClickAction;

  AvailableDoctorAds(this.item, {Key? key,this.onClickAction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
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
            padding: const EdgeInsets.symmetric(horizontal: 6.0,vertical: 2.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 4,
                ),
                ClipRRect(
                    borderRadius: BorderRadius.circular(6.0),
                  child: CachedNetworkImage(
                    imageUrl: item.getProfileImage(),
                    imageBuilder: (context, imageProvider) => Container(
                      height: 110,
                      decoration: BoxDecoration(
                        color: CMEDColor.selectedItemColor,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.fitHeight
                        ),
                      ),
                    ),
                    placeholder: (context, url) =>  Icon(
                      Icons.downloading,
                      color: Environment.environment?.primaryAccent
                    ),
                    errorWidget: (context, url, error) =>
                        SvgPicture.asset("assets/images/common/img_placeholder_stethoscope.svg",fit: BoxFit.cover,)
                  ),
                ),
                    // child: Image.network(item.getProfileImage(), fit: BoxFit.cover,height: 100.0,)),
                const SizedBox(
                  height: 4,
                ),
                Text(
                    item.name ?? "",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style:
                    const TextStyle(fontSize: 14, color: CMEDColor.blackColor,fontWeight: FontWeight.w600,)),
                const SizedBox(
                  height: 4,
                ),
                Visibility(
                  visible: item.degree != null,
                  child: Text(
                      item.degree ?? "",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style:
                      const TextStyle(fontSize: 10, color: CMEDColor.blackColor)),
                ),
                const SizedBox(
                  height: 2,
                ),
                Text(item.training
                    ?? "",
                  style:
                  const TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                ),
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
                Text(item.institutionName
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
                Text(item.bmdcNo
                    ?? "",
                  style:
                  const TextStyle(fontSize: 10, color: CMEDColor.blackColor),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
