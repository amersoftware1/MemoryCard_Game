import 'package:flutter/material.dart';
import 'CustomElements/custom_btn.dart';
import 'CustomElements/custom_text.dart';
import 'CustomElements/game_grid.dart';

class TutorialPage extends StatefulWidget {
  const TutorialPage({super.key});

  @override
  State<TutorialPage> createState() {
    return _TutorialPage();
  }
}

class _TutorialPage extends State<TutorialPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 79, 70, 229),
      body: Column(
        spacing: 150,
        children: [
          WelcomeText(),
          Padding(
            padding: const .all(10),
            child: SizedBox(
              width: .infinity,
              height: 300,
              child: Image.asset(fit: .contain, "assets/images/main_image.png"),
            ),
          ),
          Padding(
            padding: const .only(left: 70, right: 70),
            child: GetStartedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => GameGrid()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
