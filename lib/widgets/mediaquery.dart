import 'package:flutter/material.dart';

class Mediaquerys extends StatelessWidget {
  const Mediaquerys({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Height : ${MediaQuery.of(context).size.toString()}', style: TextStyle(fontSize: 20),),
            Text('Width : ${MediaQuery.of(context).size.toString()}', style: TextStyle(fontSize: 20),),
            Text('Aspect Ratio : ${MediaQuery.of(context).size.aspectRatio.toStringAsFixed(2)}', style: TextStyle(fontSize: 20),),
            Text(MediaQuery.of(context).orientation.toString(), style: TextStyle(fontSize: 20),),
          ],
        ),
      ),
    );
  }
}