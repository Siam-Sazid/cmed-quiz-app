import 'package:cmed_user_app_flutter/base/base_stateless_widget.dart';
import 'package:flutter/material.dart';
import '../../utils/color_util.dart';

class CMEDDeviceConnectionView extends BaseStatelessWidget {
  final String title;
  final String description;
  final IconData iconTopLeft;
  final IconData iconBotRight;

  CMEDDeviceConnectionView(this.title,this.description,this.iconTopLeft,this.iconBotRight);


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
                                child: Column(
                                  children: [
                                    Row(
                                      children:[
                                        Icon(
                                          iconTopLeft,
                                          color: CMEDColor
                                              .textFieldIconColor,
                                        )
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.end,
                                      children: [
                                        Icon(
                                          iconBotRight,
                                          color: CMEDColor
                                              .textFieldIconColor,
                                          size: 40,
                                        )
                                      ],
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
