import 'package:flutter/material.dart';

class Containers extends StatelessWidget {
  const Containers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          alignment: Alignment(0, 0),
          height: 200,
          width: 200,
          decoration: BoxDecoration(
            // color: Colors.red,
            // shape: BoxShape.circle,
            // border: Border.all(
            //   width: 5,
            //   color: Colors.red)
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              // shadow right-bottom
              BoxShadow(
                color: Colors.grey.shade500,
                offset: Offset(4.0, 4.0),
                blurRadius: 15.0,
                spreadRadius: 1.0,
              ),
              // shadow left-top
              BoxShadow(
                color: Colors.white,
                offset: Offset(-4.0, -4.0),
                blurRadius: 15.0,
                spreadRadius: 1.0,
              ),
            ],
          ),
          child: Text('Lamine', style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
