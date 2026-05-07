import 'package:flutter/material.dart';

class Cliprrects extends StatelessWidget {
  const Cliprrects({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: 200,
            height: 200,
            color: Colors.white,
            child: Image.network(
              "https://picsum.photos/200",
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
