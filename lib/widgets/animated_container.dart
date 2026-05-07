import 'package:flutter/material.dart';

class AnimatedContainers extends StatefulWidget {
  const AnimatedContainers({super.key});

  @override
  State<AnimatedContainers> createState() => _AnimatedContainersState();
}

class _AnimatedContainersState extends State<AnimatedContainers> {
  double boxHeight = 100;
  double boxWidth = 100;
  var boxColor = Colors.deepPurple;
  double boxX = -1;
  double boxY = -1;


  // void _expanded() {
  //   setState(() {
  //     boxHeight = 300;
  //     boxWidth = 300;
  //     boxColor = Colors.pink;
  //   });
  // }

  void _moveBox() {
    setState(() {
      boxX = 1;
      boxY = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _moveBox,
      child: Scaffold(
        body: Center(
          child: AnimatedContainer(
              duration: Duration(seconds: 10),
              alignment: Alignment(boxX, boxY),
              child: Container(
                decoration: BoxDecoration(
                color: boxColor,
                borderRadius: BorderRadius.circular(30),
              ),
              height: boxHeight,
              width: boxWidth,
              ),
            ),
        ),
      ),
    );
  }
}
