import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/color_util.dart';

class CMEDDeviceConnectionView extends BaseStatelessWidget {
  final String title;
  final String description;
   IconData? iconTopLeft;
   IconData? iconBotRight;
   IconData? iconCenter;

  CMEDDeviceConnectionView(this.title,this.description,this.iconTopLeft,this.iconBotRight,this.iconCenter);


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Container(
                                    color: CMEDColor
                                        .colorGreenLight,
                                    child: Padding(
                                      padding:
                                      const EdgeInsets.only(
                                          top: 20,
                                          bottom: 20),
                                      child: Text(
                                          title,
                                          textAlign:
                                          TextAlign.center,
                                          style: const TextStyle(
                                              fontSize: 20.0,
                                              fontWeight:
                                              FontWeight
                                                  .bold,
                                              color: CMEDColor
                                                  .primaryColor)),
                                    )))
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Container(
                              width: 60,
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Stack(
                                  children: [
                                    Visibility(
                                    visible: iconCenter==Icons.abc,
                                      child: Column(
                                        children: [
                                          Row(
                                            children:[
                                              Icon(
                                                iconTopLeft??Icons.abc,
                                                color: CMEDColor
                                                    .textFieldIconColor,
                                                size: 40,
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.end,
                                            children: [
                                              Icon(
                                                iconBotRight??Icons.abc,
                                                color: CMEDColor
                                                    .textFieldIconColor,
                                                size: 40,
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                    Visibility(
                                    visible: iconCenter!=null,
                                      child: Positioned.fill(
                                          child: Expanded(
                                              child: Icon(
                                                iconCenter??Icons.abc,
                                                color: CMEDColor
                                                    .textFieldIconColor,
                                              )
                                          )
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets
                                    .symmetric(
                                    vertical: 20,
                                    horizontal: 10),
                                child: Center(
                                  child: Text(
                                    description,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
