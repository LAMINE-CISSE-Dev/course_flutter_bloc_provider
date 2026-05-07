import 'package:flutter/material.dart';

class TexteStyle extends StatelessWidget {

  final styleT = TextStyle(
    color: Colors.amber,
    fontSize: 30,
    fontStyle: FontStyle.italic
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'Normal',
              style: TextStyle(fontSize: 30, fontStyle: FontStyle.italic),
            ),
            Text(
              'Bold',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text(
              'Italics',
              style: styleT,
            ),
          ],
        ),
      ),
    );
  }
}
