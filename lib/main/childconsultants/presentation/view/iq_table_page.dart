import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:flutter/material.dart';

class IqTablePage extends StatelessWidget {
  static String PATH = '/iq_table_page';

  const IqTablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Column(
        children: [
          CMEDHeaderWithBackWithOutUserName(
            'Iq table',
          ),
          const SizedBox(
            height: 10,
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/iq_level_table.PNG"),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          //Image.asset( width: 100,"assets/images/iq_level_table.PNG"),
        ],
      ),
    ));
  }
}
