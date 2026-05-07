import 'package:flutter/material.dart';

class Richtexts extends StatelessWidget {
  const Richtexts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Container(height: 350, width: double.infinity, color: Colors.grey[200],
            child: Image.asset('assets/images/img1.jpg', fit: BoxFit.cover,),),
            RichText(
              text: TextSpan(
              style: TextStyle(fontSize: 20),
              children: [
              TextSpan(text: 'Mitch koko ', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold ,fontStyle: FontStyle.italic),),
              TextSpan(text: 'this is a caption for Instagram'),
              ],
              ),
            )
          ],
        ),
      ),
    );
  }
}