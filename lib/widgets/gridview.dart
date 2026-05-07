import 'package:flutter/material.dart';

class Gridviews extends StatelessWidget {
  const Gridviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GridView.builder(
        // physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5),
        itemCount: 50,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(height: 200, width: 200, color: Colors.amber,
              child: Image.asset("assets/images/img3.jpg", fit: BoxFit.cover,),),
            ),
          );
        },
      ),
    );
  }
}
