import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../controller/intro_controller.dart';

class IntroPage extends GetView<IntroController> {
  static String PATH = '/intro_page';

  const IntroPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        pages: [
          PageViewModel(
            title: "",
            bodyWidget: const Center(
              child: Icon(Icons.add),
            ),
          ),
          PageViewModel(
            title: "",
            bodyWidget: const Center(
              child: Icon(Icons.add),
            ),
          ),
          PageViewModel(
            title: "",
            bodyWidget: const Center(
              child: Icon(Icons.add),
            ),
          )
        ],
        showSkipButton: true,
        showNextButton: false,
        autoScrollDuration: 1000,
        onSkip: () {},
        skip: const Text("Skip"),
        done: const Text("Done"),
        onDone: () {
          // On button pressed
        },
      ),
    );
  }
}
