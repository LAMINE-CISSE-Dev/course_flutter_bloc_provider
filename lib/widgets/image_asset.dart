import 'package:flutter/material.dart';

class ImageAssets extends StatelessWidget {
  const ImageAssets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Container(
            height: 300,
            width: 300,
            color: Colors.blue,
            child: Image.asset("assets/images/img3.jpg", fit: BoxFit.cover,)
            ),
        ),
      ),
    );
  }
}