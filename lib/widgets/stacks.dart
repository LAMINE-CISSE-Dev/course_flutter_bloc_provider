import 'package:flutter/material.dart';

class Stacks extends StatelessWidget {
  const Stacks({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      // alignment: AlignmentDirectional.topEnd,
      children: [
        Container(
          color: Colors.pink[100],
          alignment: Alignment(1, 0),
          child: Container(
            height: 100,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.pink[400],
              shape: BoxShape.circle
            ),
          ),
        ),  
      ],
    );
  }
}