import 'package:flutter/material.dart';

class Gesturedetectors extends StatefulWidget {
  const Gesturedetectors({super.key});

  @override
  State<Gesturedetectors> createState() => _GesturedetectorsState();
}

class _GesturedetectorsState extends State<Gesturedetectors> {
  int numb = 0;

  void click() {
    setState(() {
      numb ++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Tapped ${numb} times", style: TextStyle(color: Colors.purple, fontSize: 30, fontWeight: FontWeight.bold),),
            SizedBox(height: 20,),
            GestureDetector(
              onTap: click,
              child: Container(
                decoration: BoxDecoration(
                color: Colors.purple,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text("TAP HERE", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),),
                ))),
          ],
        ),
      ),
    );
  }
}
