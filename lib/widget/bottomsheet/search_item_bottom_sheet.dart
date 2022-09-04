import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../base/base_stateless_widget.dart';
import '../../utils/color_util.dart';
import '../dialog/cmed_dialog.dart';

class SearchItemListBottomSheet extends BaseStatelessWidget {
  FacilityDTO? item;
  Function? addNewMemberAction;
  Function? onItemSelect;
  Function? manageFamilyMemberAction;

  SearchItemListBottomSheet(
      {Key? key,
        this.onItemSelect,
        this.item,
        this.addNewMemberAction,
        this.manageFamilyMemberAction})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: item == null ? (MediaQuery.of(context).size.height / 3) : (MediaQuery.of(context).size.height / 2.4),
      color: CMEDColor.backgroundColor,
      child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16,16,0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        textAlign: TextAlign.center,
                        item?.nameEn ?? "",
                        style: const TextStyle(
                            color: CMEDColor.primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    InkWell(
                      child: const Icon(
                        Icons.cancel,
                        color: CMEDColor.colorGray,
                      ),
                      onTap: () {
                        Get.back();
                      },
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 12.0),
                child: Card(
                  child: Column(
                    children: [
                     const SizedBox(
                        height: 12,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                             'Location',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: CMEDColor.blackColor,
                                  fontSize: 14,
                                fontWeight: FontWeight.bold
                                ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:  [
                            Text(
                             item?.address?.addressDetails?.getShowAbleAddress() ??'N/A',
                              style: const TextStyle(
                                  color: CMEDColor.blackColor,
                                  fontSize: 14,

                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Phone Number',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: CMEDColor.blackColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),

                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:  [
                            Text(
                              item?.phone ?? 'N/A',
                              style: const TextStyle(
                                color: CMEDColor.blackColor,
                                fontSize: 14,

                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Membership benefits',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: CMEDColor.blackColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),

                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:  const [
                            Text(
                              'N/A',
                              // item?.phone ?? "",
                              style: TextStyle(
                                color: CMEDColor.blackColor,
                                fontSize: 14,

                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 12,
                      )
                    ],
                  ),
                ),
              ),
              const Spacer(),

              Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: CMEDWhiteElevatedButton('Call For Service', () => {requestCallPermission()}, ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16,
              ),
            ],
          )),
    );
  }

  Future<void> requestCallPermission() async {
    var tel = item?.phone;
    final status = await Permission.phone.request();
    if (GetPlatform.isIOS || status == PermissionStatus.granted) {
      Utils.makePhoneCall(tel??'');
    }
  }
}