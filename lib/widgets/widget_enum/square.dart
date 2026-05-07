import 'package:flutter/material.dart';

class MySquare extends StatelessWidget {
  final String child;
  const MySquare({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        height: 400,
        color: Colors.deepPurple[100],
        child: Center(child: Text(child, style: TextStyle(fontSize: 23))),
      ),
    );
  }
}
