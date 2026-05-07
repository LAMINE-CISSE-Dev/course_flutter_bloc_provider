import 'package:course_widget/bloc_udemy/bloc_timer/style/background_animated.dart';
import 'package:course_widget/bloc_udemy/bloc_timer/ui/buttons.dart';
import 'package:course_widget/bloc_udemy/bloc_timer/ui/stack_text_and_indocator.dart';
import 'package:flutter/material.dart';

class MainScaffold extends StatelessWidget {
  const MainScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mon Minuteur"),),
      body: Stack(
        children: [
          // Background
          BackgroundAnimated(),
          // Colonne avec Stack qui contient un circular et une Row Bouton
          Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,

            children: [
              Center(
                child: StackTextAndIndocator(),
              ),
              Buttons()
            ],
          )
        ],
      ),
    );
  }
}