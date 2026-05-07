import 'package:flutter/material.dart';
import 'package:slide_to_act/slide_to_act.dart';

class SlideAtions extends StatelessWidget {
  const SlideAtions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[100],
      body: Container(
          alignment: Alignment(0, 1),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SlideAction(
            borderRadius : 10,
            elevation: 0,
            innerColor: Colors.amber,
            outerColor: Colors.amber[200],
            sliderButtonIcon: Icon(Icons.lock_open, color: Colors.white,),
            text: 'Slide to Unlock',
            sliderRotate: false,
            textStyle: TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
            onSubmit: (){
              return null;
            },
          ),
        ),
      ),
    );
  }
}